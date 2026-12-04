# Flutter / audio_service
-keep class com.ryanheise.audioservice.** { *; }
-keep class com.ryanheise.just_audio.** { *; }

# flutter_secure_storage (Android Keystore)
-keep class com.it_nomads.fluttersecurestorage.** { *; }

# Keep plugin registrant
-keep class io.flutter.plugins.GeneratedPluginRegistrant { *; }

# Keep annotations used by reflection
-keepattributes *Annotation*
-dontwarn org.jetbrains.annotations.**