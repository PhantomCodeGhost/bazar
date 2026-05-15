import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/skeleton_loader.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        // Skeleton app bar
        Opacity(opacity: 0.5, child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
          child: Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              SkeletonLoader(width: 120, height: 9),
              SizedBox(height: 5),
              SkeletonLoader(width: 80, height: 11),
            ])),
            const SkeletonLoader(width: 32, height: 32, borderRadius: 10),
            const SizedBox(width: 10),
            const SkeletonLoader(width: 32, height: 32, borderRadius: 10),
          ]),
        )),
        Expanded(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SkeletonLoader(width: double.infinity, height: 38, borderRadius: 14),
            const SizedBox(height: 12),
            Row(children: const [
              SkeletonLoader(width: 60, height: 28, borderRadius: 20),
              SizedBox(width: 8),
              SkeletonLoader(width: 70, height: 28, borderRadius: 20),
              SizedBox(width: 8),
              SkeletonLoader(width: 55, height: 28, borderRadius: 20),
              SizedBox(width: 8),
              SkeletonLoader(width: 65, height: 28, borderRadius: 20),
            ]),
            const SizedBox(height: 12),
            const SkeletonLoader(width: double.infinity, height: 60, borderRadius: 16),
            const SizedBox(height: 12),
            const SkeletonLoader(width: 130, height: 9),
            const SizedBox(height: 12),
            const SkeletonProductCard(),
            const SkeletonProductCard(),
            const SkeletonProductCard(),
          ]),
        )),
        Opacity(opacity: 0.5, child: BottomNavBar(currentIndex: 0, onTap: (_) {})),
      ])),
    );
  }
}
