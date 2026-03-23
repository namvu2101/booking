import 'package:flutter/material.dart';
import 'package:new_app/routes/app_routes.dart';
import 'package:new_app/routes/route_names.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: RouteNames.home,
      onGenerateRoute: AppRoutes.generate,
    );
  }
}
