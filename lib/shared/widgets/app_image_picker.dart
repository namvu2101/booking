import 'dart:io';
import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppImagePicker extends FormField<String> {
  AppImagePicker({
    super.key,
    String? label,
    String? initialValue,
    bool enabled = true,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
    ValueChanged<String>? onChanged,
    VoidCallback? onClear,
    required Future<String?> Function() onPickImage,
    
    // Style properties
    TextStyle? labelStyle,
    TextStyle? requiredStyle,
    EdgeInsetsGeometry? fieldPadding,
    double height = 150,
    double width = double.infinity,
    BoxBorder? border,
    BorderRadiusGeometry? borderRadius,
    Widget? placeholderWidget,
  }) : super(
         autovalidateMode: AutovalidateMode.onUserInteraction,
         initialValue: initialValue,
         validator: validator,
         onSaved: onSaved,
         builder: (FormFieldState<String> state) {
           final colors = AppColors.of(state.context);
           final currentValue = state.value;

           void handlePickImage() async {
             final pickedPath = await onPickImage();
             if (pickedPath != null) {
               state.didChange(pickedPath);
               if (onChanged != null) {
                 onChanged(pickedPath);
               }
             }
           }

           void handleClear() {
             state.didChange(null);
             if (onClear != null) {
               onClear();
             } else if (onChanged != null) {
               onChanged('');
             }
           }

           Widget buildImage() {
             if (currentValue == null || currentValue.isEmpty) {
               return placeholderWidget ??
                   Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Icon(Icons.add_a_photo, color: colors.primary, size: 40),
                       const SizedBox(height: 8),
                       Text('Chọn ảnh', style: TextStyle(color: colors.primary)),
                     ],
                   );
             }

             // Logic to display either a network image or a local file
             if (currentValue.startsWith('http') || currentValue.startsWith('https')) {
               return Image.network(currentValue, fit: BoxFit.cover, width: width, height: height);
             } else {
               return Image.file(File(currentValue), fit: BoxFit.cover, width: width, height: height);
             }
           }

           return Padding(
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
                 Stack(
                   children: [
                     GestureDetector(
                       onTap: enabled ? handlePickImage : null,
                       child: Opacity(
                         opacity: enabled ? 1.0 : 0.5,
                         child: Container(
                           height: height,
                           width: width,
                           decoration: BoxDecoration(
                             color: Colors.grey.withOpacity(0.1),
                             border: border ?? Border.all(color: colors.primary, width: 1.5),
                             borderRadius: borderRadius ?? BorderRadius.circular(8),
                           ),
                           clipBehavior: Clip.hardEdge,
                           child: buildImage(),
                         ),
                       ),
                     ),
                     if (currentValue != null && currentValue.isNotEmpty && enabled)
                       Positioned(
                         top: 8,
                         right: 8,
                         child: GestureDetector(
                           onTap: handleClear,
                           child: Container(
                             padding: const EdgeInsets.all(4),
                             decoration: BoxDecoration(
                               color: Colors.black54,
                               shape: BoxShape.circle,
                             ),
                             child: const Icon(Icons.close, color: Colors.white, size: 20),
                           ),
                         ),
                       ),
                   ],
                 ),
                 if (state.hasError)
                   Padding(
                     padding: const EdgeInsets.only(top: 8, left: 12),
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
