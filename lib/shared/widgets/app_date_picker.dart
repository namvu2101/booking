import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppDatePicker extends FormField<String> {
  AppDatePicker({
    super.key,
    String? label,
    String? placeholder,
    String? initialValue,
    bool enabled = true,
    bool readOnly = false,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
    ValueChanged<String>? onChanged,
    VoidCallback? onClear,
    DateTime? minDate,
    DateTime? maxDate,

    // Style properties
    TextStyle? labelStyle,
    TextStyle? requiredStyle,
    TextStyle? valueTextStyle,
    TextStyle? placeholderStyle,
    InputBorder? border,
    EdgeInsetsGeometry? fieldPadding,
    EdgeInsetsGeometry? inputPadding,
  }) : super(
         autovalidateMode: AutovalidateMode.onUserInteraction,
         initialValue: initialValue,
         validator: validator,
         onSaved: onSaved,
         builder: (FormFieldState<String> state) {
           final colors = AppColors.of(state.context);
           final currentValue = state.value;
           DateTime? selectedDate = currentValue != null ? DateTime.tryParse(currentValue) : null;
           
           // Format display string if possible, otherwise use original string
           String displayText = placeholder ?? 'Chọn ngày';
           if (currentValue != null) {
             if (selectedDate != null) {
               displayText = '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}';
             } else {
               displayText = currentValue; // In case the value is already 'dd/mm/yyyy' from initialValue or changed
             }
           }

           void selectDate() async {
             final DateTime? pickedDate = await showDatePicker(
               context: state.context,
               initialDate: DateTime.now(),
               firstDate: minDate ?? DateTime.now(),
               lastDate: maxDate ?? DateTime(2100),
             );

             if (pickedDate != null) {
               final formatted = '${pickedDate.day}/${pickedDate.month}/${pickedDate.year}';
               state.didChange(formatted);
               onChanged?.call(formatted);
             }
           }

           return GestureDetector(
             onTap: (!enabled || readOnly) ? null : selectDate,
             child: Padding(
               padding: fieldPadding ?? const EdgeInsets.only(bottom: 16),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   if (label != null) ...[
                     Row(
                       children: [
                         Text(
                           label,
                           style: labelStyle ?? const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                         ),
                         if (validator != null)
                           Text(
                             '*',
                             style: requiredStyle ?? const TextStyle(color: Colors.red, fontSize: 14),
                           ),
                       ],
                     ),
                     const SizedBox(height: 8),
                   ],
                   Opacity(
                     opacity: enabled ? 1.0 : 0.5,
                     child: InputDecorator(
                       decoration: InputDecoration(
                         hintText: displayText,
                         errorText: state.errorText,
                         enabledBorder: border ?? OutlineInputBorder(
                           borderSide: BorderSide(color: colors.primary, width: 1.5),
                         ),
                         border: border ?? OutlineInputBorder(
                           borderSide: BorderSide(color: colors.primary, width: 1.5),
                         ),
                         contentPadding: inputPadding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                         suffixIcon: currentValue != null && onClear != null
                             ? IconButton(
                                 icon: const Icon(Icons.clear),
                                 onPressed: () {
                                   state.didChange(null);
                                   onClear();
                                 },
                               )
                             : null,
                       ),
                       child: Text(
                         displayText,
                         style: currentValue == null
                             ? (placeholderStyle ?? const TextStyle(color: Colors.grey, fontSize: 16))
                             : (valueTextStyle ?? const TextStyle(color: Colors.black, fontSize: 16)),
                       ),
                     ),
                   ),
                 ],
               ),
             ),
           );
         },
       );
}
