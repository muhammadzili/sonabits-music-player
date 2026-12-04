package com.mzili.sonabits

import android.Manifest
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import androidx.core.content.FileProvider
import com.ryanheise.audioservice.AudioServiceActivity
import com.ryanheise.audioservice.AudioServicePlugin
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

/**
 * Activity utama Sonabits.
 *
 * Catatan penting: [AudioServiceActivity] mengambil FlutterEngine dari
 * FlutterEngineCache milik audio_service. Untuk engine yang "disediakan host"
 * seperti itu, Flutter TIDAK memanggil [configureFlutterEngine], jadi channel
 * MethodChannel di sana tidak pernah terpasang (gejala:
 * MissingPluginException: No implementation found for method installApk).
 *
 * Karena itu channel dipasang langsung ke engine bersama (engine yang sama
 * dipakai Dart), di [onCreate] dan (sebagai fallback) di [configureFlutterEngine].
 */
class MainActivity : AudioServiceActivity() {

    private var boundEngine: FlutterEngine? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        attachChannel(AudioServicePlugin.getFlutterEngine(applicationContext))
        // Jaring pengaman: minta izin notifikasi dari sisi native, tidak
        // bergantung pada channel Flutter.
        window.decorView.postDelayed({ maybeAskNotificationPermission() }, 700)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        attachChannel(flutterEngine)
    }

    private fun attachChannel(engine: FlutterEngine?) {
        if (engine == null || engine === boundEngine) return
        boundEngine = engine

        MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "notificationsEnabled" -> result.success(notificationsEnabled())
                    "requestNotificationPermission" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
                            !notificationsEnabled()
                        ) {
                            ActivityCompat.requestPermissions(
                                this,
                                arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                                REQUEST_NOTIFICATION
                            )
                            result.success(false)
                        } else {
                            result.success(true)
                        }
                    }
                    "notificationStatus" -> result.success(notificationStatus())
                    "openNotificationSettings" -> {
                        openNotificationSettings()
                        result.success(true)
                    }
                    "showTestNotification" -> result.success(showTestNotification())
                    "canInstallPackages" -> result.success(canInstallPackages())
                    "openInstallSettings" -> {
                        openInstallSettings()
                        result.success(true)
                    }
                    "installApk" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrEmpty()) {
                            result.error("bad_args", "path kosong", null)
                        } else {
                            result.success(installApk(path))
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    // --- notifikasi ---------------------------------------------------------

    private fun notificationsEnabled(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return true
        return ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.POST_NOTIFICATIONS
        ) == PackageManager.PERMISSION_GRANTED
    }

    private fun maybeAskNotificationPermission() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return
        if (notificationsEnabled()) return
        val prefs = getSharedPreferences("sonabits_native", Context.MODE_PRIVATE)
        if (prefs.getBoolean("notif_requested", false)) return
        prefs.edit().putBoolean("notif_requested", true).apply()
        ActivityCompat.requestPermissions(
            this,
            arrayOf(Manifest.permission.POST_NOTIFICATIONS),
            REQUEST_NOTIFICATION
        )
    }

    private fun notificationStatus(): Map<String, Any> {
        val enabled = NotificationManagerCompat.from(this).areNotificationsEnabled()
        var importance = -1
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            importance = nm.getNotificationChannel(MEDIA_CHANNEL_ID)?.importance ?: -1
        }
        return mapOf(
            "permission" to notificationsEnabled(),
            "enabled" to enabled,
            "channelImportance" to importance,
            "sdkInt" to Build.VERSION.SDK_INT,
        )
    }

    private fun openNotificationSettings() {
        val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                .putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
        } else {
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                .setData(Uri.parse("package:$packageName"))
        }
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        startActivity(intent)
    }

    /** Kirim notifikasi percobaan di channel player. */
    private fun showTestNotification(): String {
        if (!NotificationManagerCompat.from(this).areNotificationsEnabled()) return "blocked"
        if (!notificationsEnabled()) return "blocked"
        return try {
            val notification = NotificationCompat.Builder(this, MEDIA_CHANNEL_ID)
                .setSmallIcon(applicationInfo.icon)
                .setContentTitle("Sonabits")
                .setContentText("Notifikasi aktif — kontrol player muncul di sini.")
                .setPriority(NotificationCompat.PRIORITY_LOW)
                .setAutoCancel(true)
                .build()
            NotificationManagerCompat.from(this).notify(TEST_NOTIFICATION_ID, notification)
            "ok"
        } catch (e: SecurityException) {
            "blocked"
        } catch (e: Exception) {
            "error:${e.message}"
        }
    }

    // --- install APK --------------------------------------------------------

    private fun canInstallPackages(): Boolean =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            packageManager.canRequestPackageInstalls()
        } else {
            true
        }

    private fun openInstallSettings() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startActivity(
                Intent(
                    Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:$packageName")
                ).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
        }
    }

    /** @return "ok", "permission_required", atau "error:<pesan>" */
    private fun installApk(path: String): String {
        return try {
            val file = File(path)
            if (!file.exists()) return "error:file tidak ditemukan"
            if (!canInstallPackages()) {
                openInstallSettings()
                return "permission_required"
            }
            val uri = FileProvider.getUriForFile(this, "$packageName.fileprovider", file)
            val intent = Intent(Intent.ACTION_VIEW).apply {
                setDataAndType(uri, "application/vnd.android.package-archive")
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            startActivity(intent)
            "ok"
        } catch (e: Exception) {
            "error:${e.message ?: "gagal membuka installer"}"
        }
    }

    companion object {
        private const val CHANNEL = "sonabits/native"
        private const val MEDIA_CHANNEL_ID = "com.mzili.sonabits.channel.audio"
        private const val REQUEST_NOTIFICATION = 3001
        private const val TEST_NOTIFICATION_ID = 9901
    }
}
