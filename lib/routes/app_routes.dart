import 'package:flutter/material.dart';
import 'package:new_app/features/auth/auth_screen.dart';
import 'package:new_app/routes/app_tab_navigation.dart';

import 'route_names.dart';

class AppRoutes {
  static Route<dynamic> generate(RouteSettings settings) {
    final route = settings.name;

    switch (route) {
      case RouteNames.home:
        return MaterialPageRoute(builder: (_) => const MainNavigator());

      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
