import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:new_app/shared/models/booking_model.dart';
import 'package:new_app/shared/models/venue_model.dart';
import 'package:new_app/shared/widgets/widgets.dart';

class ConfirmBookingScreen extends StatefulWidget {
  final VenueModel venue;
  final String date;

  const ConfirmBookingScreen({
    super.key,
    required this.venue,
    required this.date,
  });

  @override
  State<ConfirmBookingScreen> createState() => _ConfirmBookingScreenState();
}

class _ConfirmBookingScreenState extends State<ConfirmBookingScreen> {
  int _selectedCourt = 1;
  String _startTime = '07:00';
  String _endTime = '08:00';
  bool _isLoading = false;

  final List<String> _timeSlots = [
    '07:00', '08:00', '09:00', '16:00', '17:00', '18:00', '19:00', '20:00'
  ];

  Future<void> _submitBooking() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      AppToast.show(context, 'Chưa đăng nhập!', type: ToastType.error);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final docRef = FirebaseFirestore.instance.collection('bookings').doc();
      final newBooking = BookingModel(
        id: docRef.id,
        venueId: widget.venue.id,
        userId: user.uid,
        courtIndex: _selectedCourt,
        date: widget.date,
        startTime: _startTime,
        endTime: _endTime,
      );

      await docRef.set(newBooking.toMap());

      if (mounted) {
        AppToast.show(context, 'Đặt sân thành công!', type: ToastType.success);
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    } catch (e) {
      if (mounted) {
        AppToast.show(context, 'Lỗi đặt sân: $e', type: ToastType.error);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      isLoading: _isLoading,
      child: Scaffold(
        appBar: AppBar(title: const Text('Xác nhận Đặt sân')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.venue.name,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Địa chỉ: ${widget.venue.commune}, ${widget.venue.province}'),
              const SizedBox(height: 8),
              Text('Ngày đặt: ${widget.date}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const Divider(height: 32),
              
              const Text('1. Chọn sân (Court)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: List.generate(
                  widget.venue.totalCourts,
                  (index) => ChoiceChip(
                    label: Text('Sân ${index + 1}'),
                    selected: _selectedCourt == index + 1,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedCourt = index + 1);
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              const Text('2. Chọn ca / giờ bắt đầu', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _timeSlots.map((time) {
                  return ChoiceChip(
                    label: Text(time),
                    selected: _startTime == time,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _startTime = time;
                          // auto set end time 1 hour later for simplicity
                          int hour = int.parse(time.split(':')[0]);
                          _endTime = '${(hour + 1).toString().padLeft(2, '0')}:00';
                        });
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              Text('Giờ kết thúc dự kiến: $_endTime', style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              
              AppButton(
                text: 'Xác nhận Đặt',
                width: double.infinity,
                type: AppButtonType.primary,
                onPressed: _submitBooking,
              )
            ],
          ),
        ),
      ),
    );
  }
}
