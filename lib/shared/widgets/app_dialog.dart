import 'package:flutter/material.dart';
import 'package:new_app/shared/widgets/app_button.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppDialog {
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String? content,
    Widget? customContent,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool isDestructive = false,
  }) {
    return showDialog<T>(
      context: context,
      builder: (context) {
        final colors = AppColors.of(context);
        
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: customContent ??
              (content != null
                  ? Text(
                      content,
                      style: const TextStyle(fontSize: 16),
                    )
                  : null),
          actions: [
            if (cancelText != null || onCancel != null)
              AppButton(
                text: cancelText ?? 'Thoát',
                type: AppButtonType.text,
                textColor: Colors.grey,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 40,
                onPressed: () {
                  Navigator.of(context).pop();
                  if (onCancel != null) onCancel();
                },
              ),
            if (confirmText != null || onConfirm != null)
              AppButton(
                text: confirmText ?? 'Xác nhận',
                type: isDestructive ? AppButtonType.outlined : AppButtonType.primary,
                backgroundColor: isDestructive ? Colors.transparent : colors.primary,
                textColor: isDestructive ? Colors.red : Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 40,
                onPressed: () {
                  Navigator.of(context).pop();
                  if (onConfirm != null) onConfirm();
                },
              ),
          ],
        );
      },
    );
  }
}
