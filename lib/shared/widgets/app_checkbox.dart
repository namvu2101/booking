import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppCheckbox extends FormField<bool> {
  AppCheckbox({
    super.key,
    required String label,
    bool initialValue = false,
    bool enabled = true,
    FormFieldSetter<bool>? onSaved,
    FormFieldValidator<bool>? validator,
    ValueChanged<bool>? onChanged,
    
    // Style properties
    TextStyle? labelStyle,
    Color? activeColor,
    EdgeInsetsGeometry? padding,
  }) : super(
          initialValue: initialValue,
          onSaved: onSaved,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          builder: (FormFieldState<bool> state) {
            final colors = AppColors.of(state.context);
            final bool value = state.value ?? false;

            void handleChanged(bool? newValue) {
              if (newValue != null && enabled) {
                state.didChange(newValue);
                if (onChanged != null) {
                  onChanged(newValue);
                }
              }
            }

            return Padding(
              padding: padding ?? const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: enabled ? () => handleChanged(!value) : null,
                    child: Opacity(
                      opacity: enabled ? 1.0 : 0.5,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: value,
                            onChanged: enabled ? handleChanged : null,
                            activeColor: activeColor ?? colors.primary,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              label,
                              style: labelStyle ?? const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (state.hasError)
                    Padding(
                      padding: const EdgeInsets.only(top: 4, left: 12),
                      child: Text(
                        state.errorText!,
                        style: const TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ),
                ],
              ),
            );
          },
        );
}
