import 'package:flutter/material.dart';

/// Memberi tahu widget overlay (mis. pemutar) navigator tab mana yang aktif,
/// supaya halaman yang dibuka dari pemutar tetap menampilkan bar nav + mini player.
class ShellScope extends InheritedWidget {
  final GlobalKey<NavigatorState> activeNavigator;

  const ShellScope({
    super.key,
    required this.activeNavigator,
    required super.child,
  });

  static ShellScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ShellScope>();

  /// Buka [page] di navigator tab yang aktif. Return false kalau tidak ada.
  static bool pushInTab(BuildContext context, Widget page) {
    final navigator = maybeOf(context)?.activeNavigator.currentState;
    if (navigator == null) return false;
    navigator.push(MaterialPageRoute(builder: (_) => page));
    return true;
  }

  @override
  bool updateShouldNotify(ShellScope oldWidget) =>
      oldWidget.activeNavigator != activeNavigator;
}
