import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../buttons/bm_fab_button.dart';

/// Définition d'un onglet de la bottom tab bar
class BmTabItem {
  const BmTabItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

/// Bottom tab bar glassmorphisme — 5 onglets avec FAB central, dot actif.
/// Correspond à `.bottom-tabbar` dans les wireframes.
class BmBottomTabBar extends StatelessWidget {
  const BmBottomTabBar({
    super.key,
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
    required this.onFabTap,
    this.fabIcon = Icons.add,
  });

  final List<BmTabItem> tabs;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onFabTap;
  final IconData fabIcon;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // 2 onglets à gauche, FAB au centre, 2 onglets à droite
    final leftTabs = tabs.take(2).toList();
    final rightTabs = tabs.skip(2).toList();

    Widget bar = SizedBox(
      height: 82,
      child: Container(
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF0F172A).withValues(alpha: 0.94)
            : Colors.white.withValues(alpha: 0.95),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: colors.glassBorder)),
      ),
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 10),
      child: Row(
        children: [
          // Onglets gauche
          ...leftTabs.asMap().entries.map((e) => _buildTab(context, e.value, e.key)),
          // FAB central
          Expanded(
            child: Center(child: BmFabButton(icon: Icon(fabIcon), onPressed: onFabTap)),
          ),
          // Onglets droite
          ...rightTabs.asMap().entries.map(
                (e) => _buildTab(context, e.value, e.key + 2),
              ),
        ],
      ),
    ),
    );

    if (isDark) {
      bar = ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: bar,
        ),
      );
    }

    return bar;
  }

  Widget _buildTab(BuildContext context, BmTabItem tab, int index) {
    final isActive = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // Dot actif
            if (isActive)
              Positioned(
                top: 0,
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.blue,
                    boxShadow: [BoxShadow(color: AppColors.blue.withValues(alpha: 0.6), blurRadius: 8)],
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 4, 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    tab.icon,
                    size: AppDimensions.iconXl,
                    color: isActive ? AppColors.blue : const Color(0xFF64748B),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    tab.label,
                    style: AppTextStyles.tabLabel(context).copyWith(
                      color: isActive ? AppColors.blue : const Color(0xFF64748B),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
