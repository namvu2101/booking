import 'package:flutter/material.dart';
import 'package:new_app/shared/widgets/app_select_bottom/app_select_modal.dart';
import 'package:new_app/shared/widgets/app_select_bottom/models/item_modal_style.dart';
import 'package:new_app/shared/widgets/app_select_bottom/models/item_select.dart';
import 'package:new_app/shared/widgets/app_select_bottom/models/modal_config.dart';

class AppBottomPickerFormField extends FormField<String> {
  AppBottomPickerFormField({
    super.key,
    List<ItemSelect>? items,
    String? label,
    String? placeholder,
    String? initialValue,
    bool? enabled,
    bool? readOnly,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator? validator,
    ValueChanged<ItemSelect>? onChanged,
    VoidCallback? onClear,

    // style props
    TextStyle? labelStyle,
    TextStyle? requiredStyle,
    TextStyle? valueTextStyle,
    TextStyle? placeholderStyle,
    InputBorder? border,
    EdgeInsetsGeometry? fieldPadding,
    EdgeInsetsGeometry? inputPadding,
    ItemModalStyle? itemModalStyle,
    ModalConfig? modalConfig,
  }) : super(
         autovalidateMode: AutovalidateMode.onUserInteraction,
         initialValue: initialValue,
         validator: validator,
         onSaved: onSaved,
         builder: (state) {
           void onChangedWrapper(ItemSelect item) {
             state.didChange(item.value);
             onChanged?.call(item);
           }

           void onClearWrapper() {
             if (state.value != null) {
               state.didChange(null);
               onClear?.call();
             }
           }

           return AppBottomPicker(
             label: label,
             placeholder: placeholder,
             items: items ?? [],
             value: state.value,
             onClear: onClear != null ? onClearWrapper : null,
             onChanged: onChangedWrapper,
             validator: validator,
             enabled: enabled ?? true,
             readOnly: readOnly ?? false,
             errorText: state.errorText,
             // forward styles
             labelStyle: labelStyle,
             requiredStyle: requiredStyle,
             valueTextStyle: valueTextStyle,
             placeholderStyle: placeholderStyle,
             border: border,
             fieldPadding: fieldPadding,
             inputPadding: inputPadding,
             itemModalStyle: itemModalStyle,
             modalConfig: modalConfig,
           );
         },
       );
}
