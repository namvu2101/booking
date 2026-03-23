import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppSlider extends FormField<double> {
  AppSlider({
    super.key,
    required String label,
    double initialValue = 0.0,
    bool enabled = true,
    double min = 0.0,
    double max = 100.0,
    int? divisions,
    String Function(double)? labelFormatter,
    ValueChanged<double>? onChanged,
    FormFieldSetter<double>? onSaved,
    FormFieldValidator<double>? validator,
    
    // Style properties
    TextStyle? labelStyle,
    Color? activeColor,
    EdgeInsetsGeometry? padding,
  }) : super(
          initialValue: initialValue,
          onSaved: onSaved,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          builder: (FormFieldState<double> state) {
            final colors = AppColors.of(state.context);
            final double value = state.value ?? min;

            void handleChanged(double newValue) {
              if (enabled) {
                state.didChange(newValue);
                if (onChanged != null) {
                  onChanged(newValue);
                }
              }
            }

            return Padding(
              padding: padding ?? const EdgeInsets.only(bottom: 16),
              child: Opacity(
                opacity: enabled ? 1.0 : 0.5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          label,
                          style: labelStyle ?? const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        Text(
                          labelFormatter != null ? labelFormatter(value) : value.toStringAsFixed(1),
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                        )
                      ],
                    ),
                    const SizedBox(height: 8),
                    SliderTheme(
                      data: SliderTheme.of(state.context).copyWith(
                        activeTrackColor: activeColor ?? colors.primary,
                        thumbColor: activeColor ?? colors.primary,
                        overlayColor: (activeColor ?? colors.primary).withOpacity(0.2),
                        inactiveTrackColor: Colors.grey.withOpacity(0.3),
                      ),
                      child: Slider(
                        value: value,
                        min: min,
                        max: max,
                        divisions: divisions,
                        label: labelFormatter != null ? labelFormatter(value) : value.toStringAsFixed(1),
                        onChanged: enabled ? handleChanged : null,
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
              ),
            );
          },
        );
}
