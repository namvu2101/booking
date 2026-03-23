class BookingFormData {
  String province;
  String commune;
  String date;

  BookingFormData({
    required this.province,
    required this.commune,
    required this.date,
  });

  @override
  String toString() {
    return 'province: $province, commune: $commune, date: $date';
  }
}
