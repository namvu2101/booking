import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppRadioItem<T> {
  final String label;
  final T value;

  const AppRadioItem({
    required this.label,
    required this.value,
  });
}

class AppRadioGroup<T> extends FormField<T> {
  AppRadioGroup({
    super.key,
    required List<AppRadioItem<T>> items,
    String? headerLabel,
    T? initialValue,
    bool enabled = true,
    Axis direction = Axis.vertical,
    FormFieldSetter<T>? onSaved,
    FormFieldValidator<T>? validator,
    ValueChanged<T>? onChanged,
    
    // Style properties
    TextStyle? headerStyle,
    TextStyle? itemLabelStyle,
    Color? activeColor,
    EdgeInsetsGeometry? padding,
  }) : super(
          initialValue: initialValue,
          onSaved: onSaved,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          builder: (FormFieldState<T> state) {
            final colors = AppColors.of(state.context);
            final T? groupValue = state.value;

            void handleChanged(T? newValue) {
              if (newValue != null && enabled) {
                state.didChange(newValue);
                if (onChanged != null) {
                  onChanged(newValue);
                }
              }
            }

            Widget buildItems() {
              final widgetItems = items.map((item) {
                return GestureDetector(
                  onTap: enabled ? () => handleChanged(item.value) : null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio<T>(
                        value: item.value,
                        groupValue: groupValue,
                        onChanged: enabled ? handleChanged : null,
                        activeColor: activeColor ?? colors.primary,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.label,
                        style: itemLabelStyle ?? const TextStyle(fontSize: 14),
                      ),
                      if (direction == Axis.horizontal) const SizedBox(width: 16),
                    ],
                  ),
                );
              }).toList();

              if (direction == Axis.horizontal) {
                return Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: widgetItems,
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widgetItems,
                );
              }
            }

            return Padding(
              padding: padding ?? const EdgeInsets.only(bottom: 16),
              child: Opacity(
                opacity: enabled ? 1.0 : 0.5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (headerLabel != null) ...[
                      Text(
                        headerLabel,
                        style: headerStyle ?? const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                    ],
                    buildItems(),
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
