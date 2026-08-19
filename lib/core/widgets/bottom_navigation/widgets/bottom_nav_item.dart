import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({super.key, this.icon, required this.isActive});

  final IconData? icon;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 28),
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: isActive
            ? const Color(0xFF3b82F6).withValues(alpha: 0.25)
            : null,
      ),
      child: TweenAnimationBuilder<Color?>(
        duration: const Duration(milliseconds: 300),
        tween: ColorTween(
          end: isActive ? context.primaryColor : context.black,
        ),
        builder: (context, color, child) {
          return Icon(
            icon,
            size: 24,
            color: color,
          );
        },
      ),
    );
  }
}
