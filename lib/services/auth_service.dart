import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class AuthService {
  final String baseUrl = "https://692aab777615a15ff24d4e27.mockapi.io/users";

  Future<UserModel?> login(String username, String password) async {
    try {
      final url = Uri.parse(baseUrl);
      final res = await http.get(url);

      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);

        // Cari user yang cocok username & password-nya
        final matchedUser = data.firstWhere(
          (user) =>
              user['username'].toString() == username &&
              user['password'].toString() == password,
          orElse: () => null,
        );

        if (matchedUser == null) return null;

        return UserModel.fromJson(matchedUser);
      }

      return null;
    } catch (e) {
      print("Login error: $e");
      return null;
    }
  }

  Future<bool> register(String username, String password) async {
    final email = "$username@gmail.com";
    final url = Uri.parse(baseUrl);

    final res = await http.post(
      url,
      body: {
        "username": username,
        "password": password,
        "email": email,
      },
    );

    return res.statusCode == 201;
  }
}
