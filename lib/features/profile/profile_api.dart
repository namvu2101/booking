import 'dart:convert';
import 'package:http/http.dart' as http;

class ProfileApi {
  Future<String> fetchUserName() async {
    final res = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
    );
    return jsonDecode(res.body)['name'];
  }
}
