import 'package:flutter/material.dart';

/// Pindah halaman dengan efek fade + geser halus.
Route<T> rute<T>(Widget halaman) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, animation, secondaryAnimation) => halaman,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final kurva = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: kurva,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.06, 0),
            end: Offset.zero,
          ).animate(kurva),
          child: child,
        ),
      );
    },
  );
}

/// Widget muncul perlahan (fade + naik) dengan jeda sesuai urutan.
class Muncul extends StatelessWidget {
  final Widget child;
  final int urutan;

  const Muncul({super.key, required this.child, this.urutan = 0});

  @override
  Widget build(BuildContext context) {
    final int u = urutan > 8 ? 8 : urutan;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 380 + u * 70),
      curve: Curves.easeOutCubic,
      builder: (context, v, anak) {
        return Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(0, 18 * (1 - v)),
            child: anak,
          ),
        );
      },
      child: child,
    );
  }
}
