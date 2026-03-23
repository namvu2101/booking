import 'package:flutter/material.dart';
import 'package:new_app/features/auth/auth_screen.dart';
import 'package:new_app/features/home/home_screen.dart';
import 'package:new_app/screens/detail.dart';
import './route_names.dart';

class TabRoutes {
  static Route<dynamic> home(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.homeTab:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Tab route not found'))),
        );
    }
  }

  static Route<dynamic> menu(RouteSettings settings) {
    switch (settings.name) {
      // case RouteNames.menuTab:
      //   return MaterialPageRoute(builder: (_) => const MenuScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Tab route not found'))),
        );
    }
  }
}
