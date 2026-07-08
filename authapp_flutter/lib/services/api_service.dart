import 'dart:convert';
import 'package:http/http.dart' as http;

import '../utils/constants.dart';

class ApiService {
  // Signup
  Future<Map<String, dynamic>> signup({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("${Constants.baseUrl}/auth/signup"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    return jsonDecode(response.body);
  }

  // Login
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("${Constants.baseUrl}/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    return jsonDecode(response.body);
  }

  // Save User Data
  Future<Map<String, dynamic>> saveUserData({
    required int userId,
    required String fullName,
    required int age,
    required String city,
  }) async {
    final response = await http.post(
      Uri.parse("${Constants.baseUrl}/user/save"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "userId": userId,
        "fullName": fullName,
        "age": age,
        "city": city,
      }),
    );

    return jsonDecode(response.body);
  }

  // Fetch User Data
  Future<List<dynamic>> fetchUserData(int userId) async {
    final response = await http.get(
      Uri.parse("${Constants.baseUrl}/user/$userId"),
    );

    return jsonDecode(response.body);
  }
}
