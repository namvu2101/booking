import 'package:flutter/material.dart';
import 'package:new_app/shared/widgets/app_select_bottom/models/item_modal_style.dart';
import 'package:new_app/shared/widgets/app_select_bottom/models/item_select.dart';
import 'package:new_app/shared/widgets/app_select_bottom/models/modal_config.dart';
import 'package:new_app/shared/constants/app_colors.dart';

class AppBottomPicker extends StatefulWidget {
  final String? label;
  final String? placeholder;
  final List<ItemSelect> items;
  final String? value;
  final bool enabled;
  final bool readOnly;
  final ValueChanged<ItemSelect>? onChanged;
  final VoidCallback? onClear;
  final FormFieldValidator? validator;
  final String? errorText;

  // ===== STYLE PROPS (THÊM) =====
  final TextStyle? labelStyle;
  final TextStyle? requiredStyle;
  final TextStyle? valueTextStyle;
  final TextStyle? placeholderStyle;
  final InputBorder? border;
  final EdgeInsetsGeometry? fieldPadding;
  final EdgeInsetsGeometry? inputPadding;
  final ItemModalStyle? itemModalStyle;
  final ModalConfig? modalConfig;

  const AppBottomPicker({
    super.key,
    this.label,
    this.placeholder,
    required this.items,
    this.onChanged,
    this.value,
    this.onClear,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.errorText,

    // styles
    this.labelStyle,
    this.requiredStyle,
    this.valueTextStyle,
    this.placeholderStyle,
    this.border,
    this.fieldPadding,
    this.inputPadding,
    this.itemModalStyle,
    this.modalConfig,
  });

  @override
  State<AppBottomPicker> createState() => _AppBottomPickerState();
}

class _AppBottomPickerState extends State<AppBottomPicker> {
  final searchController = TextEditingController();
  List<ItemSelect> data = [];

  @override
  void initState() {
    super.initState();
    data = widget.items;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    // searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ItemSelect? selectedItem;
    final colors = AppColors.of(context);

    if (widget.value == null) {
      selectedItem = null;
    } else {
      selectedItem = widget.items.cast<ItemSelect?>().firstWhere(
        (item) => item!.value == widget.value,
        orElse: () => null,
      );
    }

    final String displayText =
        selectedItem?.label ?? widget.placeholder ?? 'Chọn';
    final bool isEmpty = selectedItem == null;

    return GestureDetector(
      onTap: () => {
        if (widget.enabled && !widget.readOnly) {_openModal(context)},
      },
      child: Padding(
        padding: widget.fieldPadding ?? const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  widget.label ?? '',
                  style:
                      widget.labelStyle ??
                      const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                ),
                if (widget.validator != null && widget.label != null)
                  Text(
                    '*',
                    style:
                        widget.requiredStyle ??
                        const TextStyle(color: Colors.red, fontSize: 14),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Opacity(
              opacity: (widget.enabled) ? 1.0 : 0.5,
              child: InputDecorator(
                decoration: InputDecoration(
                  hintText: displayText,
                  errorText: widget.errorText,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: colors.primary, width: 1.5),
                  ),

                  border:
                      widget.border ??
                      OutlineInputBorder(
                        borderSide: BorderSide(
                          color: colors.primary,
                          width: 1.5,
                        ),
                      ),
                  contentPadding:
                      widget.inputPadding ??
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  suffixIcon: widget.value != null && widget.onClear != null
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: widget.onClear,
                        )
                      : null,
                ),
                child: Text(
                  displayText,
                  style: isEmpty
                      ? (widget.placeholderStyle ??
                            const TextStyle(color: Colors.grey, fontSize: 16))
                      : (widget.valueTextStyle ??
                            const TextStyle(color: Colors.black, fontSize: 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModalContent(BuildContext context, ScrollController controller) {
    List<ItemSelect> filteredData = List.from(widget.items);
    bool isLoading = false;
    AppColors colors = AppColors.of(context);

    return StatefulBuilder(
      builder: (context, setModalState) {
        Future<void> onSearch(String value) async {
          setModalState(() {
            isLoading = true;
          });

          await Future.delayed(const Duration(milliseconds: 300));

          final result = widget.items
              .where(
                (item) =>
                    item.label.toLowerCase().contains(value.toLowerCase()),
              )
              .toList();

          setModalState(() {
            filteredData = result;
            isLoading = false;
          });
        }

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'Tìm kiếm',
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  isDense: true,
                ),
                onChanged: (value) {
                  onSearch(value);
                },
              ),

              if (isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 6),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              // 📜 LIST
              if (!isLoading)
                Expanded(
                  child: ListView.separated(
                    controller: controller,
                    itemCount: filteredData.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 4),
                    padding: const EdgeInsets.only(top: 8),
                    itemBuilder: (_, index) {
                      final item = filteredData[index];
                      final bool isSelected = item.value == widget.value;

                      Color? backgroundColor;
                      if (isSelected) {
                        backgroundColor =
                            widget.itemModalStyle?.selectedColor ??
                            Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.08);
                      }

                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.pop(context, item),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            borderRadius: BorderRadius.circular(12),
                            border: isSelected
                                ? Border.all(color: colors.primary, width: 1.5)
                                : null,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.label,
                                  textAlign:
                                      widget.itemModalStyle?.textAlign ??
                                      TextAlign.start,
                                  style:
                                      widget.itemModalStyle?.textStyle ??
                                      const TextStyle(fontSize: 15),
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check,
                                  size: 20,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _openModal(BuildContext context) {
    final double minSize = widget.modalConfig?.minSize ?? 0.5;
    final double maxSize = widget.modalConfig?.maxSize ?? 0.8;
    final double initialSize = widget.modalConfig?.initialSize ?? minSize;
    final bool snap = widget.modalConfig?.snap ?? true;
    final bool drag = widget.modalConfig?.drag ?? true;

    showModalBottomSheet<ItemSelect>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        final controller = ScrollController();

        if (!drag) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: FractionallySizedBox(
              heightFactor: initialSize,
              child: _buildModalContent(context, controller),
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: initialSize,
            minChildSize: minSize,
            maxChildSize: maxSize,
            snap: snap,
            snapSizes: [minSize, maxSize],
            builder: (context, scrollController) {
              return _buildModalContent(context, scrollController);
            },
          ),
        );
      },
    ).then((selected) {
      if (selected != null) {
        widget.onChanged?.call(selected);
      }
    });
  }
}
