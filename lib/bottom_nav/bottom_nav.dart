import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onChanged,
  });

  final int currentIndex;
  final ValueChanged<int> onChanged;

  static const _items = <_BottomNavItem>[
    _BottomNavItem(icon: Icons.settings_outlined),
    _BottomNavItem(icon: Icons.notifications_none_outlined),
    _BottomNavItem(icon: Icons.mail_outline_rounded),
    _BottomNavItem(icon: Icons.format_list_bulleted_rounded),
    _BottomNavItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final safeBottom = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSizes.bottomNavHorizontalPadding,
        0,
        AppSizes.bottomNavHorizontalPadding,
        AppSizes.bottomNavBottomPadding + safeBottom,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.bottomNavBar,
          borderRadius: BorderRadius.circular(AppSizes.bottomNavBarRadius),
          boxShadow: const [
            BoxShadow(
              color: AppColors.bottomNavShadow,
              blurRadius: AppSizes.bottomNavShadowBlur,
              offset: Offset(0, AppSizes.bottomNavShadowOffsetY),
            ),
          ],
        ),
        child: SizedBox(
          height: AppSizes.bottomNavBarHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_items.length, (i) {
              final item = _items[i];
              final selected = i == currentIndex;

              return _NavButton(
                selected: selected,
                icon: selected ? (item.activeIcon ?? item.icon) : item.icon,
                iconColor: selected
                    ? AppColors.bottomNavIconActive
                    : AppColors.bottomNavIconInactive,
                selectedBg: AppColors.bottomNavActivePill,
                onTap: () => onChanged(i),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.selected,
    required this.icon,
    required this.iconColor,
    required this.selectedBg,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final Color iconColor;
  final Color selectedBg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final child = AnimatedContainer(
      duration: AppSizes.bottomNavSelectionDuration,
      curve: Curves.easeOut,
      width: selected
          ? AppSizes.bottomNavHitSelected
          : AppSizes.bottomNavHitUnselected,
      height: selected
          ? AppSizes.bottomNavHitSelected
          : AppSizes.bottomNavHitUnselected,
      decoration: BoxDecoration(
        color: selected ? selectedBg : Colors.transparent,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: AppSizes.bottomNavIconSize, color: iconColor),
    );

    return InkResponse(
      onTap: onTap,
      radius: AppSizes.bottomNavInkRadius,
      highlightShape: BoxShape.circle,
      child: child,
    );
  }
}

class _BottomNavItem {
  const _BottomNavItem({required this.icon, this.activeIcon});

  final IconData icon;
  final IconData? activeIcon;
}
