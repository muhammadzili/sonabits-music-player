import 'dart:io';

import 'package:flutter/material.dart';

/// Cover dengan placeholder yang aman untuk URL kosong / gagal load.
class CoverImage extends StatelessWidget {
  final String url;
  final String? localPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final double iconSize;

  const CoverImage({
    super.key,
    required this.url,
    this.localPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.iconSize = 28,
  });

  Widget _placeholder(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFF282828),
      alignment: Alignment.center,
      child: Icon(
        Icons.music_note_rounded,
        size: iconSize,
        color: Colors.white24,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget child;
    final local = localPath;
    if (local != null && local.isNotEmpty) {
      child = Image.file(
        File(local),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, _, __) => _placeholder(context),
      );
    } else if (url.trim().isEmpty) {
      child = _placeholder(context);
    } else {
      child = Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, _, __) => _placeholder(context),
        loadingBuilder: (context, widget, progress) {
          if (progress == null) return widget;
          return Container(
            width: width,
            height: height,
            color: const Color(0xFF232323),
            alignment: Alignment.center,
            child: const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
      );
    }

    final radius = borderRadius ?? BorderRadius.circular(8);
    return ClipRRect(borderRadius: radius, child: child);
  }
}
