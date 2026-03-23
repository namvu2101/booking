import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppTabItem {
  final String title;
  final Widget content;
  final IconData? icon;

  const AppTabItem({
    required this.title,
    required this.content,
    this.icon,
  });
}

class AppTabs extends StatefulWidget {
  final List<AppTabItem> tabs;
  final int initialIndex;
  final bool isScrollable;
  final ValueChanged<int>? onTabChanged;
  
  // Style config
  final Color? indicatorColor;
  final Color? labelColor;
  final Color? unselectedLabelColor;

  const AppTabs({
    super.key,
    required this.tabs,
    this.initialIndex = 0,
    this.isScrollable = false,
    this.onTabChanged,
    this.indicatorColor,
    this.labelColor,
    this.unselectedLabelColor,
  }) : assert(tabs.length > 0);

  @override
  State<AppTabs> createState() => _AppTabsState();
}

class _AppTabsState extends State<AppTabs> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: widget.tabs.length,
      initialIndex: widget.initialIndex,
      vsync: this,
    );
    _tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      widget.onTabChanged?.call(_tabController.index);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      children: [
        TabBar(
          controller: _tabController,
          isScrollable: widget.isScrollable,
          indicatorColor: widget.indicatorColor ?? colors.primary,
          indicatorWeight: 3.0,
          labelColor: widget.labelColor ?? colors.primary,
          unselectedLabelColor: widget.unselectedLabelColor ?? Colors.grey,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          tabs: widget.tabs.map((tab) {
            if (tab.icon != null) {
              return Tab(
                text: tab.title,
                icon: Icon(tab.icon),
              );
            }
            return Tab(text: tab.title);
          }).toList(),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: widget.tabs.map((tab) => tab.content).toList(),
          ),
        ),
      ],
    );
  }
}
