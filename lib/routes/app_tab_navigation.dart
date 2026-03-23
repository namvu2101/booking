import 'package:flutter/material.dart';
import 'package:new_app/routes/tab_routes.dart';
import 'package:new_app/routes/route_names.dart';

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _index = 0;

  final _homeKey = GlobalKey<NavigatorState>();
  final _menuKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          Navigator(
            key: _homeKey,
            initialRoute: RouteNames.homeTab,
            onGenerateRoute: TabRoutes.home,
          ),
          Navigator(
            key: _menuKey,
            initialRoute: RouteNames.menuTab,
            onGenerateRoute: TabRoutes.menu,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }
}
