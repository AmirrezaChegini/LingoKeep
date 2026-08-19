import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/widgets/bottom_navigation/widgets/bottom_nav_item.dart';
import 'package:lingo_keep/features/master/domain/entity/bottom_nav_entity.dart';

class MyBottomNav extends StatelessWidget {
  const MyBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<BottomNavEntity> items;
  final int currentIndex;
  final void Function(int index)? onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: context.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        selectedFontSize: 14,
        unselectedFontSize: 14,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: MyTextStyle.medium,
        unselectedLabelStyle: MyTextStyle.medium,
        selectedItemColor: context.primaryColor,
        unselectedItemColor: context.black,
        backgroundColor: context.backgroundApp,
        items: items
            .map(
              (e) => BottomNavigationBarItem(
                icon: BottomNavItem(icon: e.icon, isActive: false),
                activeIcon: BottomNavItem(icon: e.activeIcon, isActive: true),
                label: e.title ?? '',
                tooltip: e.title ?? '',
              ),
            )
            .toList(),
      ),
    );
  }
}
