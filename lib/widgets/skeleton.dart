import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Membungkus skeleton dengan efek shimmer yang mengikuti tema terang/gelap.
///
/// Shimmer memakai bentuk child sebagai "topeng", jadi cukup bungkus sekali
/// di level paling atas dan semua [SkeletonBox] di dalamnya ikut berkilau.
class SkeletonShimmer extends StatelessWidget {
  const SkeletonShimmer({super.key, required this.child, this.enabled = true});

  final Widget child;

  /// `false` menghentikan animasi, skeleton tampil statis.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE0E0E0),
      highlightColor: isDark
          ? const Color(0xFF3F3F3F)
          : const Color(0xFFF5F5F5),
      enabled: enabled,
      child: child,
    );
  }
}

/// Kotak abu-abu pengganti teks, gambar, dll.
///
/// Warna harus buram (putih); warna sebenarnya diatur oleh [SkeletonShimmer].
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({super.key, this.width, this.height = 16, this.radius = 8});

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// Lingkaran pengganti avatar.
class SkeletonCircle extends StatelessWidget {
  const SkeletonCircle({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}
