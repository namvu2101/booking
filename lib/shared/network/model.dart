class CommuneModel {
  final String code;
  final String name;
  final String? englishName;
  final String? level;
  final String provinceCode;
  final String provinceName;
  final String decree;

  CommuneModel({
    required this.code,
    required this.name,
    this.englishName,
    required this.level,
    required this.provinceCode,
    required this.provinceName,
    required this.decree,
  });

  factory CommuneModel.fromJson(Map<String, dynamic> json) {
    return CommuneModel(
      code: json['code'],
      name: json['name'],
      englishName: json['englishName'],
      level: json['administrativeLevel'],
      provinceCode: json['provinceCode'],
      provinceName: json['provinceName'],
      decree: json['decree'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'level': level,
      'provinceCode': provinceCode,
      'provinceName': provinceName,
    };
  }
}
