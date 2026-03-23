import 'package:flutter/material.dart';
import 'toast_type.dart';

class ToastConfig {
  final Color color;
  final IconData icon;

  const ToastConfig({required this.color, required this.icon});

  factory ToastConfig.fromType(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const ToastConfig(color: Colors.green, icon: Icons.check_circle);
      case ToastType.info:
        return const ToastConfig(color: Colors.blue, icon: Icons.info);
      case ToastType.warning:
        return const ToastConfig(color: Colors.orange, icon: Icons.warning);
      case ToastType.error:
      default:
        return const ToastConfig(color: Colors.red, icon: Icons.error);
    }
  }
}
