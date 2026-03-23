import 'package:flutter/material.dart';
import 'toast_type.dart';
import 'toast_config.dart';
import 'top_toast_widget.dart';

class AppToast {
  static void show(
    BuildContext context,
    String message, {
    ToastType type = ToastType.error,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    final config = ToastConfig.fromType(type);

    entry = OverlayEntry(
      builder: (_) => TopToastWidget(
        message: message,
        config: config,
        duration: duration,
        onClose: () => entry.remove(),
      ),
    );

    overlay.insert(entry);
  }

  // Helper cho code gọn hơn
  static void success(BuildContext c, String msg) =>
      show(c, msg, type: ToastType.success);

  static void info(BuildContext c, String msg) =>
      show(c, msg, type: ToastType.info);

  static void warning(BuildContext c, String msg) =>
      show(c, msg, type: ToastType.warning);

  static void error(BuildContext c, String msg) =>
      show(c, msg, type: ToastType.error);
}
