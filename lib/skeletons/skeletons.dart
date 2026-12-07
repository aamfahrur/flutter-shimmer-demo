import 'package:flutter/material.dart';

import '../widgets/skeleton.dart';

/// Ukuran skeleton sengaja dibuat mirip konten aslinya (lihat
/// `contents/contents.dart`) agar layout tidak melompat saat data muncul.

class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SkeletonCircle(size: 96),
          const SizedBox(height: 16),
          const SkeletonBox(width: 160, height: 22),
          const SizedBox(height: 8),
          const SkeletonBox(width: 110, height: 14),
          const SizedBox(height: 20),
          const SkeletonBox(height: 14),
          const SizedBox(height: 8),
          const SkeletonBox(height: 14),
          const SizedBox(height: 8),
          const SkeletonBox(width: 200, height: 14),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              3,
              (_) => const Column(
                children: [
                  SkeletonBox(width: 48, height: 22),
                  SizedBox(height: 6),
                  SkeletonBox(width: 64, height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ListSkeleton extends StatelessWidget {
  const ListSkeleton({super.key, this.itemCount = 8});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (_, _) => const Row(
        children: [
          SkeletonCircle(size: 48),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: 150, height: 16),
                SizedBox(height: 8),
                SkeletonBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CardSkeleton extends StatelessWidget {
  const CardSkeleton({super.key, this.itemCount = 2});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List.generate(
          itemCount,
          (_) => const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(height: 160, radius: 16),
                SizedBox(height: 12),
                SkeletonBox(width: 220, height: 20),
                SizedBox(height: 8),
                SkeletonBox(height: 14),
                SizedBox(height: 6),
                SkeletonBox(width: 260, height: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProductGridSkeleton extends StatelessWidget {
  const ProductGridSkeleton({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.72,
      ),
      itemCount: itemCount,
      itemBuilder: (_, _) => const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: SkeletonBox(height: double.infinity, radius: 12)),
          SizedBox(height: 10),
          SkeletonBox(width: 110, height: 14),
          SizedBox(height: 6),
          SkeletonBox(width: 60, height: 14),
        ],
      ),
    );
  }
}
