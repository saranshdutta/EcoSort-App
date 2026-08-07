import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Tab> tabs;
  final TabController? controller;

  const CustomTabBar({
    super.key,
    required this.tabs,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TabBar(
      controller: controller,
      tabs: tabs,
      labelColor: theme.colorScheme.primary,
      unselectedLabelColor: Colors.grey,
      indicatorColor: theme.colorScheme.primary,
      indicatorWeight: 3,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kTextTabBarHeight);
}
