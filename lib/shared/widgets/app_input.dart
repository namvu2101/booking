import 'package:flutter/material.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppInput extends StatefulWidget {
  final String? label;
  final String? placeholder;
  final String? initialValue;
  final FormFieldSetter<String>? onSaved;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final bool readOnly;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final int? maxLines;

  // Style properties
  final TextStyle? labelStyle;
  final TextStyle? requiredStyle;
  final TextStyle? hintStyle;
  final TextStyle? inputTextStyle;
  final InputBorder? border;
  final EdgeInsetsGeometry? fieldPadding;
  final EdgeInsetsGeometry? inputPadding;
  final TextDirection? textDirection;
  final TextAlign? textAlign;

  const AppInput({
    super.key,
    this.label,
    this.placeholder,
    this.initialValue = '',
    this.onSaved,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.readOnly = false,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.maxLines = 1,
    this.labelStyle,
    this.requiredStyle,
    this.hintStyle,
    this.inputTextStyle,
    this.border,
    this.fieldPadding,
    this.inputPadding,
    this.textDirection,
    this.textAlign,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _obscure = true;

  bool get isPasswordField => widget.keyboardType == TextInputType.visiblePassword;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
    _obscure = isPasswordField;
  }

  @override
  void didUpdateWidget(covariant AppInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue && widget.initialValue != _controller.text) {
      _controller.text = widget.initialValue ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Widget? _buildSuffixIcon() {
    if (isPasswordField) {
      return IconButton(
        icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
        onPressed: () {
          setState(() {
            _obscure = !_obscure;
          });
        },
      );
    }

    if (_controller.text.isNotEmpty && widget.enabled && !widget.readOnly) {
      return IconButton(
        icon: const Icon(Icons.clear_outlined, size: 18),
        onPressed: () {
          _controller.clear();
          widget.onChanged?.call('');
          setState(() {});
        },
      );
    }

    return widget.suffixIcon;
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: widget.fieldPadding ?? const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.label != null) ...[
            Row(
              children: [
                Text(
                  widget.label!,
                  style: widget.labelStyle ?? const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                if (widget.validator != null)
                  Text(
                    '*',
                    style: widget.requiredStyle ?? const TextStyle(color: Colors.red, fontSize: 14),
                  ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          TextFormField(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: widget.validator,
            onSaved: widget.onSaved,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            controller: _controller,
            keyboardType: widget.keyboardType,
            obscureText: _obscure,
            focusNode: _focusNode,
            maxLines: widget.maxLines,
            textDirection: widget.textDirection ?? TextDirection.ltr,
            textAlign: widget.textAlign ?? TextAlign.left,
            style: widget.inputTextStyle,
            decoration: InputDecoration(
              hintText: widget.placeholder,
              hintStyle: widget.hintStyle ?? const TextStyle(fontSize: 14, color: Colors.grey),
              enabledBorder: widget.border ?? OutlineInputBorder(
                borderSide: BorderSide(color: colors.primary, width: 1.5),
              ),
              border: widget.border ?? OutlineInputBorder(
                borderSide: BorderSide(color: colors.primary, width: 1.5),
              ),
              contentPadding: widget.inputPadding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              suffixIcon: _buildSuffixIcon(),
            ),
            onTapOutside: (_) => _focusNode.unfocus(),
            onChanged: (value) {
              setState(() {});
              widget.onChanged?.call(value);
            },
          ),
        ],
      ),
    );
  }
}
