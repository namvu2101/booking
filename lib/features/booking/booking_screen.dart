import 'package:flutter/material.dart';
import 'package:new_app/features/booking/booking_options.dart';
import 'package:new_app/features/home/model/home_items.dart';

class BookingScreen extends StatelessWidget {
  final BookingItem booking;
  const BookingScreen({super.key, required this.booking});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(booking.name.toUpperCase())),
      body: Padding(padding: EdgeInsets.all(16), child: BookingOptions()),
    );
  }
}
