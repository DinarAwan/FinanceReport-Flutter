// lib/core/layouts/user_layout.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_provider.dart';

class UserLayout extends ConsumerWidget {
  final Widget child;

  const UserLayout({
    super.key,
    required this.child,
  });

  int _getSelectedIndex(String location) {
    if (location.startsWith('/user/dashboard')) return 0;
    if (location.startsWith('/user/income')) return 1;
    if (location.startsWith('/user/expense')) return 2;
    if (location.startsWith('/user/report')) return 3;

    return 0;
  }

  void _onDestinationSelected(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/user/dashboard');
        break;
      case 1:
        context.go('/user/income');
        break;
      case 2:
        context.go('/user/expense');
        break;
      case 3:
        context.go('/user/report');
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).uri.toString();
    final selectedIndex = _getSelectedIndex(location);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Finance App'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () {
              ref.read(authProvider.notifier).logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            labelType: NavigationRailLabelType.all,
            onDestinationSelected: (index) {
              _onDestinationSelected(context, index);
            },
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.add_circle_outline),
                selectedIcon: Icon(Icons.add_circle),
                label: Text('Income'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.remove_circle_outline),
                selectedIcon: Icon(Icons.remove_circle),
                label: Text('Expense'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart),
                label: Text('Report'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }
}