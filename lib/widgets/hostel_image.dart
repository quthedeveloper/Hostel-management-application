import 'package:flutter/material.dart';

// Responsive image placeholder — no asset files needed.
// Gabriel will swap in real photos later; until then this fills
// whatever box it is given, on any screen size, with no overflow.
//
// Usage:
//   HostelImage(width: 96, height: 96)          -> fixed thumbnail
//   HostelImage(height: 200)                    -> full-width header
//   AspectRatio(aspectRatio: 16/9, child: HostelImage()) -> flexible
class HostelImage extends StatelessWidget {
  final double? width;
  final double? height;
  final double radius;
  final IconData icon;

  const HostelImage({
    super.key,
    this.width,
    this.height,
    this.radius = 12,
    this.icon = Icons.apartment,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: width ?? double.infinity,
        height: height,
        constraints: const BoxConstraints(minHeight: 60),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF7DD3FC), Color(0xFF166534)],
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Icon scales with the box, so it fits small cards
            // and big headers alike.
            final size = (constraints.maxWidth.isFinite
                    ? constraints.maxWidth
                    : 120) *
                0.38;
            return Center(
              child: Icon(
                icon,
                color: Colors.white.withOpacity(0.9),
                size: size.clamp(24, 90),
              ),
            );
          },
        ),
      ),
    );
  }
}
