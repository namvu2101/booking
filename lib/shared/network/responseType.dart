import 'package:new_app/shared/network/model.dart';

class CommuneResponse {
  final String requestId;
  final List<CommuneModel> communes;

  CommuneResponse({required this.requestId, required this.communes});

  factory CommuneResponse.fromJson(Map<String, dynamic> json) {
    final list = json['communes'] as List;

    return CommuneResponse(
      requestId: json['requestId'],
      communes: list.map((e) => CommuneModel.fromJson(e)).toList(),
    );
  }
}
