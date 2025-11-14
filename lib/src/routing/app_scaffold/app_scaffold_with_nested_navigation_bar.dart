// Stateful nested navigation based on:
// https://github.com/flutter/packages/blob/main/packages/go_router/example/lib/stateful_shell_route.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:archi_flutter_riverpod/src/routing/navigation_bar/app_navigation_bar.dart';
import 'package:go_router/go_router.dart';

class AppScaffoldWithNestedNavigationBar extends ConsumerStatefulWidget {
  const AppScaffoldWithNestedNavigationBar({
    required this.navigationShell,
    super.key,
  });
  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<AppScaffoldWithNestedNavigationBar> createState() =>
      _AppScaffoldWithNestedNavigationBarState();
}

class _AppScaffoldWithNestedNavigationBarState
    extends ConsumerState<AppScaffoldWithNestedNavigationBar> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.navigationShell.currentIndex;
  }

  void _goBranch(int index) {
    widget.navigationShell.goBranch(
      index,
      // A common pattern when using bottom navigation bars is to support
      // navigating to the initial location when tapping the item that is
      // already active. This example demonstrates how to support this behavior,
      // using the initialLocation parameter of goBranch.
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  void didUpdateWidget(covariant AppScaffoldWithNestedNavigationBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.navigationShell != widget.navigationShell) {
      _selectedIndex = widget.navigationShell.currentIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        widget.navigationShell,
        AppNavigationBar(
          selectedIndex: _selectedIndex,
          onIndexChanged: _goBranch,
        ),
      ],
    );
  }
}
