import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

enum AppButtonType {
  primary,
  outlined,
  text,
}

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final AppButtonType type;
  final double? width;
  final double height;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.type = AppButtonType.primary,
    this.width,
    this.height = 48.0,
    this.borderRadius = 8.0,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isPrimary = type == AppButtonType.primary;
    final isOutlined = type == AppButtonType.outlined;
    final isDisabled = onPressed == null || isLoading;

    final defaultBgColor = isPrimary ? colors.primary : Colors.transparent;
    final defaultTextColor = isPrimary ? Colors.white : colors.primary;

    final effectiveBgColor = backgroundColor ?? defaultBgColor;
    final effectiveTextColor = textColor ?? defaultTextColor;

    Widget childWidget = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(effectiveTextColor),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                icon!,
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: TextStyle(
                  color: isDisabled ? effectiveTextColor.withOpacity(0.5) : effectiveTextColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          );

    final style = ButtonStyle(
      padding: WidgetStateProperty.all(padding ?? const EdgeInsets.symmetric(horizontal: 16)),
      minimumSize: WidgetStateProperty.all(Size(width ?? 0, height)),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return effectiveBgColor.withOpacity(0.5);
        }
        return effectiveBgColor;
      }),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: isOutlined
              ? BorderSide(
                  color: isDisabled ? colors.primary.withOpacity(0.5) : colors.primary,
                  width: 1.5,
                )
              : BorderSide.none,
        ),
      ),
      elevation: WidgetStateProperty.all(isPrimary ? 2 : 0),
    );

    switch (type) {
      case AppButtonType.outlined:
        return OutlinedButton(
          onPressed: isDisabled ? null : onPressed,
          style: style,
          child: childWidget,
        );
      case AppButtonType.text:
        return TextButton(
          onPressed: isDisabled ? null : onPressed,
          style: style,
          child: childWidget,
        );
      case AppButtonType.primary:
      default:
        return ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: style,
          child: childWidget,
        );
    }
  }
}
