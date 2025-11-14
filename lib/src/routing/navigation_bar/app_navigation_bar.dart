import 'package:archi_flutter_riverpod/src/models/constants/app_assets.g.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:archi_flutter_riverpod/src/localization/app_localizations_bootstrap.dart';
import 'package:archi_flutter_riverpod/src/localization/arb/app_localizations.dart';
import 'package:archi_flutter_riverpod/src/routing/navigation_bar/app_navigation_bar_item.dart';
import 'package:archi_flutter_riverpod/src/common/theme/data/theme_data.dart';

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({
    required this.selectedIndex,
    required this.onIndexChanged,
    super.key,
  });

  final int selectedIndex;
  final void Function(int) onIndexChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    const items = AppNavigationBarItem.values;

    return SizedBox(
      height: theme.sizes.xxl * 2.2,
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onIndexChanged,
        type: BottomNavigationBarType.fixed,
        backgroundColor: theme.colors.primary50,
        selectedItemColor: theme.colorScheme.tertiary,
        unselectedItemColor: theme.colors.baseWhite,
        unselectedFontSize: theme.sizes.sm,
        selectedFontSize: theme.sizes.sm,
        items: items.mapIndexed((index, item) {
          return BottomNavigationBarItem(
            icon: _getIconForItem(item, theme, false),
            activeIcon: _getIconForItem(item, theme, true),
            label: _getLabelForItem(item, l10n),
          );
        }).toList(),
      ),
    );
  }

  Widget _getIconForItem(
    AppNavigationBarItem item,
    ThemeData theme,
    bool isActive,
  ) {
    switch (item) {
      case AppNavigationBarItem.home:
        return Image.asset(
          AppAssets.ASSETS_IMAGES_ICON_HOME_PNG,
          color: isActive ? theme.colorScheme.tertiary : null,
        );
      case AppNavigationBarItem.history:
        return Image.asset(
          AppAssets.ASSETS_IMAGES_ICON_HISTORY_PNG,
          color: isActive ? theme.colorScheme.tertiary : null,
        );
      case AppNavigationBarItem.profile:
        return Image.asset(
          AppAssets.ASSETS_IMAGES_ICON_SETTINGS_PNG,
          color: isActive ? theme.colorScheme.tertiary : null,
        );
    }
  }

  String _getLabelForItem(AppNavigationBarItem item, AppLocalizations l10n) {
    switch (item) {
      case AppNavigationBarItem.home:
        return l10n.home;
      case AppNavigationBarItem.history:
        return l10n.history;
      case AppNavigationBarItem.profile:
        return l10n.settings;
    }
  }
}
