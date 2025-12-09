import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/information_model.dart';

class InformationService {
  final String baseUrl = "https://692aab777615a15ff24d4e27.mockapi.io/information";

  Future<List<InformationModel>> fetchInfo() async {
    final res = await http.get(Uri.parse(baseUrl));

    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => InformationModel.fromJson(e)).toList();
    }
    return [];
  }

  Future<bool> addInfo(InformationModel info) async {
    final res = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(info.toJson()),
    );
    return res.statusCode == 201;
  }

  Future<bool> updateInfo(String id, InformationModel info) async {
    final res = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(info.toJson()),
    );
    return res.statusCode == 200;
  }

  Future<bool> deleteInfo(String id) async {
    final res = await http.delete(Uri.parse("$baseUrl/$id"));
    return res.statusCode == 200;
  }
}
