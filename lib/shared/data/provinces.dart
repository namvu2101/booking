class Province {
  final String code;
  final String name;
  final String level;

  Province({required this.code, required this.name, required this.level});

  factory Province.fromJson(Map<String, dynamic> json) {
    return Province(
      code: json['code'] as String,
      name: json['name'] as String,
      level: json['administrativeLevel'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'code': code, 'name': name, 'level': level};
  }
}

final List<Province> provinceData = [
  Province(code: '01', name: 'Thành phố Hà Nội', level: 'Thành phố Trung ương'),
  Province(code: '04', name: 'Tỉnh Cao Bằng', level: 'Tỉnh'),
  Province(code: '08', name: 'Tỉnh Tuyên Quang', level: 'Tỉnh'),
  Province(code: '11', name: 'Tỉnh Điện Biên', level: 'Tỉnh'),
  Province(code: '12', name: 'Tỉnh Lai Châu', level: 'Tỉnh'),
  Province(code: '14', name: 'Tỉnh Sơn La', level: 'Tỉnh'),
  Province(code: '15', name: 'Tỉnh Lào Cai', level: 'Tỉnh'),
  Province(code: '19', name: 'Tỉnh Thái Nguyên', level: 'Tỉnh'),
  Province(code: '20', name: 'Tỉnh Lạng Sơn', level: 'Tỉnh'),
  Province(code: '22', name: 'Tỉnh Quảng Ninh', level: 'Tỉnh'),
  Province(code: '24', name: 'Tỉnh Bắc Ninh', level: 'Tỉnh'),
  Province(code: '25', name: 'Tỉnh Phú Thọ', level: 'Tỉnh'),
  Province(
    code: '31',
    name: 'Thành phố Hải Phòng',
    level: 'Thành phố Trung ương',
  ),
  Province(code: '33', name: 'Tỉnh Hưng Yên', level: 'Tỉnh'),
  Province(code: '37', name: 'Tỉnh Ninh Bình', level: 'Tỉnh'),
  Province(code: '38', name: 'Tỉnh Thanh Hóa', level: 'Tỉnh'),
  Province(code: '40', name: 'Tỉnh Nghệ An', level: 'Tỉnh'),
  Province(code: '42', name: 'Tỉnh Hà Tĩnh', level: 'Tỉnh'),
  Province(code: '44', name: 'Tỉnh Quảng Trị', level: 'Tỉnh'),
  Province(code: '46', name: 'Thành phố Huế', level: 'Thành phố Trung ương'),
  Province(
    code: '48',
    name: 'Thành phố Đà Nẵng',
    level: 'Thành phố Trung ương',
  ),
  Province(code: '51', name: 'Tỉnh Quảng Ngãi', level: 'Tỉnh'),
  Province(code: '52', name: 'Tỉnh Gia Lai', level: 'Tỉnh'),
  Province(code: '56', name: 'Tỉnh Khánh Hòa', level: 'Tỉnh'),
  Province(code: '66', name: 'Tỉnh Đắk Lắk', level: 'Tỉnh'),
  Province(code: '68', name: 'Tỉnh Lâm Đồng', level: 'Tỉnh'),
  Province(code: '75', name: 'Tỉnh Đồng Nai', level: 'Tỉnh'),
  Province(
    code: '79',
    name: 'Thành phố Hồ Chí Minh',
    level: 'Thành phố Trung ương',
  ),
  Province(code: '80', name: 'Tỉnh Tây Ninh', level: 'Tỉnh'),
  Province(code: '82', name: 'Tỉnh Đồng Tháp', level: 'Tỉnh'),
  Province(code: '86', name: 'Tỉnh Vĩnh Long', level: 'Tỉnh'),
  Province(code: '91', name: 'Tỉnh An Giang', level: 'Tỉnh'),
  Province(
    code: '92',
    name: 'Thành phố Cần Thơ',
    level: 'Thành phố Trung ương',
  ),
  Province(code: '96', name: 'Tỉnh Cà Mau', level: 'Tỉnh'),
];
