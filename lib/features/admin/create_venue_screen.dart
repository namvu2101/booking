import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_app/shared/models/venue_model.dart';
import 'package:new_app/shared/widgets/widgets.dart';

class CreateVenueScreen extends StatefulWidget {
  const CreateVenueScreen({super.key});

  @override
  State<CreateVenueScreen> createState() => _CreateVenueScreenState();
}

class _CreateVenueScreenState extends State<CreateVenueScreen> {
  final _formKey = GlobalKey<FormState>();
  
  String name = '';
  String type = 'Bóng đá';
  String province = '';
  String commune = '';
  int totalCourts = 1;

  bool _isLoading = false;

  Future<void> _submitVenue() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() { _isLoading = true; });

    try {
      final docRef = FirebaseFirestore.instance.collection('venues').doc();
      final newVenue = VenueModel(
        id: docRef.id,
        name: name,
        type: type,
        province: province,
        commune: commune,
        totalCourts: totalCourts,
        createdAt: DateTime.now(),
      );

      await docRef.set(newVenue.toMap());
      
      if (mounted) {
        AppToast.show(context, 'Tạo sân thành công!', type: ToastType.success);
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        AppToast.show(context, 'Lỗi: $e', type: ToastType.error);
      }
    } finally {
      if (mounted) {
        setState(() { _isLoading = false; });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      isLoading: _isLoading,
      child: Scaffold(
        appBar: AppBar(title: const Text('Tạo Địa Điểm Sân')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                AppInput(
                  label: 'Tên Sân / Cơ sở',
                  placeholder: 'VD: Sân Bóng Chảo Lửa',
                  validator: (val) => val == null || val.isEmpty ? 'Vui lòng nhập tên' : null,
                  onSaved: (val) => name = val ?? '',
                ),
                AppRadioGroup<String>(
                  headerLabel: 'Loại sân',
                  items: const [
                    AppRadioItem(label: 'Bóng đá', value: 'Bóng đá'),
                    AppRadioItem(label: 'Cầu lông', value: 'Cầu lông'),
                    AppRadioItem(label: 'Tennis', value: 'Tennis'),
                  ],
                  initialValue: type,
                  onSaved: (val) => type = val ?? 'Bóng đá',
                  onChanged: (val) => setState(() => type = val),
                  direction: Axis.horizontal,
                ),
                AppInput(
                  label: 'Tỉnh/Thành phố',
                  placeholder: 'VD: TP. Hồ Chí Minh',
                  validator: (val) => val == null || val.isEmpty ? 'Vui lòng nhập Tỉnh/Thành phố' : null,
                  onSaved: (val) => province = val ?? '',
                ),
                AppInput(
                  label: 'Phường/Xã/Quận',
                  placeholder: 'VD: Quận Tân Bình',
                  validator: (val) => val == null || val.isEmpty ? 'Vui lòng nhập Phường/Xã/Quận' : null,
                  onSaved: (val) => commune = val ?? '',
                ),
                AppInput(
                  label: 'Số lượng sân con',
                  placeholder: 'VD: 4',
                  keyboardType: TextInputType.number,
                  validator: (val) {
                    if (val == null || val.isEmpty) return 'Vui lòng nhập số sân';
                    if (int.tryParse(val) == null) return 'Phải là số hợp lệ';
                    return null;
                  },
                  onSaved: (val) => totalCourts = int.parse(val ?? '1'),
                ),
                const SizedBox(height: 24),
                AppButton(
                  text: 'Lưu Địa Điểm',
                  width: double.infinity,
                  onPressed: _submitVenue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
