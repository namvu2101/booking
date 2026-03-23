import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_app/shared/models/venue_model.dart';
import 'package:new_app/shared/widgets/widgets.dart';

import 'confirm_booking_screen.dart';

class AvailableVenuesScreen extends StatefulWidget {
  final String province;
  final String commune;
  final String date;
  final String type;

  const AvailableVenuesScreen({
    super.key,
    required this.province,
    required this.commune,
    required this.date,
    required this.type,
  });

  @override
  State<AvailableVenuesScreen> createState() => _AvailableVenuesScreenState();
}

class _AvailableVenuesScreenState extends State<AvailableVenuesScreen> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<VenueModel>> _fetchVenues() async {
    final snapshot = await _db
        .collection('venues')
        .where('province', isEqualTo: widget.province)
        // .where('commune', isEqualTo: widget.commune) 
        // Note: Firestore requires composite index if using multiple equalities.
        // We can filter locally or assume only province for now if indexing isn't done yet.
        .where('type', isEqualTo: widget.type)
        .get();

    final venues = snapshot.docs
        .map((doc) => VenueModel.fromMap(doc.data(), doc.id))
        .where((v) => widget.commune.isEmpty || v.commune == widget.commune)
        .toList();

    return venues;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách Sân trống'),
        subtitle: Text('Ngày: ${widget.date}'),
      ),
      body: FutureBuilder<List<VenueModel>>(
        future: _fetchVenues(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return AppEmptyState(
              icon: Icons.error_outline,
              title: 'Lỗi tải dữ liệu',
              description: snapshot.error.toString(),
            );
          }
          final venues = snapshot.data ?? [];

          if (venues.isEmpty) {
            return const AppEmptyState(
              icon: Icons.search_off,
              title: 'Không tìm thấy sân',
              description: 'Vui lòng thử tìm kiếm địa điểm khác hoặc ngày khác.',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: venues.length,
            itemBuilder: (context, index) {
              final venue = venues[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        venue.name,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '${venue.commune}, ${venue.province}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('Số lượng sân: ${venue.totalCourts}'),
                      const SizedBox(height: 16),
                      AppButton(
                        text: 'Chọn sân này',
                        width: double.infinity,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ConfirmBookingScreen(
                                venue: venue,
                                date: widget.date,
                              ),
                            ),
                          );
                        },
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
