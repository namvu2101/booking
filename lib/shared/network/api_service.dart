import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:http/http.dart' as http;
import 'package:new_app/shared/network/api_response.dart';
import 'package:new_app/shared/network/model.dart';
import 'package:new_app/shared/network/responseType.dart';

DatabaseReference get databaseRef => FirebaseDatabase.instance.ref();

class ApiService {
  static const String baseUrl = 'https://your-api.com/api';

  /// Headers mặc định
  static Map<String, String> _headers({String? token}) {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<ApiResponse<CommuneModel>> postCommune(
    CommuneModel data,
  ) async {
    try {
      await databaseRef
          .child('communes/${data.provinceCode}/${data.code}')
          .set(data.toJson());
      return ApiResponse.success(data);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  static Future<ApiResponse<CommuneResponse>> getListCommune(String id) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://production.cas.so/address-kit/2025-07-01/provinces/$id/communes',
        ),
      );

      return _handleResponse<CommuneResponse>(
        response,
        (json) => CommuneResponse.fromJson(json),
      );
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  // /// GET
  // static Future<ApiResponse> get(String endpoint, {String? token}) async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse('$baseUrl$endpoint'),
  //       headers: _headers(token: token),
  //     );

  //     return _handleResponse(response);
  //   } catch (e) {
  //     return ApiResponse.error(e.toString());
  //   }
  // }

  // /// POST
  // static Future<ApiResponse> post(
  //   String endpoint, {
  //   Map<String, dynamic>? body,
  //   String? token,
  // }) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse('$baseUrl$endpoint'),
  //       headers: _headers(token: token),
  //       body: jsonEncode(body),
  //     );

  //     return _handleResponse(response);
  //   } catch (e) {
  //     return ApiResponse.error(e.toString());
  //   }
  // }

  // /// PUT
  // static Future<ApiResponse> put(
  //   String endpoint, {
  //   Map<String, dynamic>? body,
  //   String? token,
  // }) async {
  //   try {
  //     final response = await http.put(
  //       Uri.parse('$baseUrl$endpoint'),
  //       headers: _headers(token: token),
  //       body: jsonEncode(body),
  //     );

  //     return _handleResponse(response);
  //   } catch (e) {
  //     return ApiResponse.error(e.toString());
  //   }
  // }

  // /// DELETE
  // static Future<ApiResponse> delete(String endpoint, {String? token}) async {
  //   try {
  //     final response = await http.delete(
  //       Uri.parse('$baseUrl$endpoint'),
  //       headers: _headers(token: token),
  //     );

  //     return _handleResponse(response);
  //   } catch (e) {
  //     return ApiResponse.error(e.toString());
  //   }
  // }

  /// Xử lý response chung
  static ApiResponse<T> _handleResponse<T>(
    http.Response response,
    T Function(dynamic json) fromJson,
  ) {
    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = fromJson(decoded);
      return ApiResponse.success(data);
    } else {
      return ApiResponse.error(
        decoded['message'] ?? 'Something went wrong',
        statusCode: response.statusCode,
      );
    }
  }
}
