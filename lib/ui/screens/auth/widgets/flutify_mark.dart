import 'package:flutter/material.dart';

/// The circular launcher mark for compact surfaces.
class FlutifyMark extends StatelessWidget {
  final double size;
  final bool glow;

  const FlutifyMark({super.key, this.size = 72, this.glow = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: glow
          ? BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0x461ED760),
                  blurRadius: size * 0.6,
                  spreadRadius: -size * 0.12,
                  offset: Offset(0, size * 0.18),
                ),
              ],
            )
          : null,
      child: Image.asset(
        'assets/brand/farsi/mark.png',
        fit: BoxFit.contain,
        excludeFromSemantics: true,
        cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).ceil(),
      ),
    );
  }
}

/// Persian lettering and mark are one image. Keep the mark on the right
/// regardless of the surrounding text direction.
class FlutifyWordmark extends StatelessWidget {
  final double width;

  const FlutifyWordmark({super.key, this.width = 224});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Image.asset(
      dark
          ? 'assets/brand/farsi/on_dark.png'
          : 'assets/brand/farsi/on_light.png',
      width: width,
      height: width * 800 / 2588,
      fit: BoxFit.contain,
      semanticLabel: 'فلاتیفای',
      cacheWidth: (width * MediaQuery.devicePixelRatioOf(context)).ceil(),
    );
  }
}
