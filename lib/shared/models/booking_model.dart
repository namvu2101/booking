enum BookingStatus { pending, confirmed, cancelled }

class BookingModel {
  final String id;
  final String venueId;
  final String userId;
  final int courtIndex;
  final String date; // Format: YYYY-MM-DD
  final String startTime; // Format: HH:mm
  final String endTime; // Format: HH:mm
  final BookingStatus status;

  BookingModel({
    required this.id,
    required this.venueId,
    required this.userId,
    required this.courtIndex,
    required this.date,
    required this.startTime,
    required this.endTime,
    this.status = BookingStatus.pending,
  });

  factory BookingModel.fromMap(Map<String, dynamic> data, String id) {
    BookingStatus parseStatus(String? statusStr) {
      if (statusStr == 'confirmed') return BookingStatus.confirmed;
      if (statusStr == 'cancelled') return BookingStatus.cancelled;
      return BookingStatus.pending;
    }

    return BookingModel(
      id: id,
      venueId: data['venueId'] ?? '',
      userId: data['userId'] ?? '',
      courtIndex: data['courtIndex'] ?? 1,
      date: data['date'] ?? '',
      startTime: data['startTime'] ?? '',
      endTime: data['endTime'] ?? '',
      status: parseStatus(data['status']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'venueId': venueId,
      'userId': userId,
      'courtIndex': courtIndex,
      'date': date,
      'startTime': startTime,
      'endTime': endTime,
      'status': status.name,
    };
  }
}
