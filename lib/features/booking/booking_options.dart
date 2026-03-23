import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:new_app/shared/data/provinces.dart';
import 'package:new_app/shared/network/api_service.dart';
import 'package:new_app/shared/widgets/app_date_picker.dart';
import 'package:new_app/shared/widgets/app_select_bottom/app_select.dart';
import 'package:new_app/shared/widgets/app_select_bottom/models/item_select.dart';
import 'package:new_app/shared/widgets/app_button.dart';

import 'package:new_app/features/auth/auth_provider.dart' as import_auth;
import 'package:new_app/features/auth/auth_screen.dart' as import_auth_screen;
import 'package:new_app/features/booking/available_venues_screen.dart' as import_available;

import 'booking_model.dart';

class BookingOptions extends StatefulWidget {
  const BookingOptions({super.key});

  @override
  State<BookingOptions> createState() => _BookingOptionsState();
}

class _BookingOptionsState extends State<BookingOptions> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final BookingFormData _formData = BookingFormData(
    province: '',
    commune: '',
    date: '',
  );
  String? commune;
  String? date;
  List<ItemSelect> communes = [];
  final List<ItemSelect> items = provinceData.map((province) {
    return ItemSelect(
      // id: province.code,
      label: province.name,
      value: province.code,
    );
  }).toList();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void _handleProvinceChange(ItemSelect item) async {
    setState(() {
      _formData.province = item.value; // ✅ đúng
      _formData.commune = ''; // reset xã
      communes = [];
    });

    final res = await ApiService.getListCommune(item.value);

    if (res.isSuccess && res.data != null) {
      setState(() {
        communes = res.data!.communes
            .map((c) => ItemSelect(label: c.name, value: c.code))
            .toList();
      });
    } else {
      print(res.message);
    }
  }

  void _handleSaveCities() async {
    final snapshot = await databaseRef.child("cities").get();
    if (snapshot.exists) {
      print(snapshot.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppBottomPickerFormField(
            items: items,
            label: 'Chọn tỉnh thành',
            onChanged: _handleProvinceChange,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Vui lòng chọn tỉnh thành';
              }
              return null;
            },
          ),
          if (_formData.province.isNotEmpty)
            AppBottomPickerFormField(
              items: communes,
              label: 'Chọn tỉnh thành',
              onChanged: (value) => setState(() {
                _formData.commune = value.value;
              }),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Vui lòng chọn tỉnh thành';
                }
                return null;
              },
            ),
          AppDatePicker(
            label: 'Ngày đặt sân',
            validator: (value) =>
                value == null || value.isEmpty ? 'Vui lòng chọn ngày' : null,
            onChanged: (value) {
              setState(() {
                _formData.date = value;
              });
            },
          ),
          const SizedBox(height: 24),
          AppButton(
            text: 'Tìm kiếm sân',
            width: double.infinity,
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                
                final auth = context.read<import_auth.AuthProvider>(); // Ensure provider import
                if (!auth.isLoggedIn) {
                  final success = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const import_auth_screen.LoginScreen()),
                  );
                  if (success != true) return; // User cancelled login
                }

                // Proceed to search venues
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => import_available.AvailableVenuesScreen(
                        province: _formData.province,
                        commune: _formData.commune,
                        date: _formData.date!,
                        type: 'Bóng đá', // Assuming default for now
                      ),
                    ),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
