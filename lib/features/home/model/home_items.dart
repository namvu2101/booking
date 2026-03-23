class BookingItem {
  final int id;
  final String name;
  final String imagePath;

  BookingItem({required this.id, required this.name, required this.imagePath});

  factory BookingItem.fromJson(Map<String, dynamic> json) {
    return BookingItem(
      id: json['id'],
      name: json['name'],
      imagePath: json['image'],
    );
  }
  static getAll() {
    return items;
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'image': imagePath};
  }
}

final List<BookingItem> items = [
  BookingItem(
    id: 1,
    name: 'Sân cầu lông',
    imagePath: 'assets/images/badminton.png',
  ),
  BookingItem(
    id: 2,
    name: 'Sân Pickleball',
    imagePath: 'assets/images/pickleball2.png',
  ),
  BookingItem(id: 3, name: 'Sân bóng đá', imagePath: 'assets/images/football.png'),
  BookingItem(id: 4, name: 'Sân tennis', imagePath: 'assets/images/tennis.png'),
];
