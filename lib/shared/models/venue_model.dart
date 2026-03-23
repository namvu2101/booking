class VenueModel {
  final String id;
  final String name;
  final String type; // e.g. football, badminton, tennis
  final String province;
  final String commune;
  final int totalCourts;
  final DateTime createdAt;

  VenueModel({
    required this.id,
    required this.name,
    required this.type,
    required this.province,
    required this.commune,
    required this.totalCourts,
    required this.createdAt,
  });

  factory VenueModel.fromMap(Map<String, dynamic> data, String id) {
    return VenueModel(
      id: id,
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      province: data['province'] ?? '',
      commune: data['commune'] ?? '',
      totalCourts: data['totalCourts'] ?? 1,
      createdAt: data['createdAt'] != null 
          ? DateTime.parse(data['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'type': type,
      'province': province,
      'commune': commune,
      'totalCourts': totalCourts,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
