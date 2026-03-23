import 'package:flutter/material.dart';
import 'package:new_app/shared/widgets/app_input.dart';
import 'package:new_app/components/app_select_bottom/app_select.dart';
import 'package:new_app/components/app_select_bottom/models/item_select.dart';
import 'package:new_app/components/app_select_bottom/models/modal_config.dart';
import 'package:new_app/screens/screen1.dart';

class BookingFormData {
  String? friend1;
  String? friend2;
  String? name;

  @override
  String toString() {
    return 'friend1: $friend1, friend2: $friend2, name: $name';
  }
}

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final BookingFormData _formData = BookingFormData();

  late final List<ItemSelect> convert;

  @override
  void initState() {
    super.initState();
    final friends = Friend.getListFriends();
    convert = friends
        .map(
          (friend) => ItemSelect(
            value: friend.last_name,
            label: '${friend.first_name} ${friend.last_name}',
          ),
        )
        .toList();
  }

  void onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      debugPrint(_formData.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Form(
        key: _formKey,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                AppInput(
                  initialValue: 'Romanoff',
                  label: 'Test',
                  onSaved: (v) => _formData.name = v,
                  keyboardType: TextInputType.visiblePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email không được để trống';
                    }
                    return null;
                  },
                ),

                AppBottomPickerFormField(
                  initialValue: 'Romanoff',
                  label: 'Test',
                  items: convert,
                  onSaved: (v) => _formData.friend1 = v,
                  modalConfig: ModalConfig(drag: false),
                ),

                AppBottomPickerFormField(
                  label: 'Test2',
                  items: convert,
                  onSaved: (v) => _formData.friend2 = v,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email không được để trống';
                    }
                    return null;
                  },
                ),
                ElevatedButton(
                  onPressed: onSubmit,
                  child: const Text('Submit'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
