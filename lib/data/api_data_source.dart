import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/tv_show_model.dart';

class ApiDataSource {
  static const String baseUrl = "https://api.tvmaze.com";

  // Mengembalikan List berisi TvShowModel
  static Future<List<TvShowModel>> loadShows() async {
    final response = await http.get(Uri.parse("$baseUrl/shows")); // [cite: 11]
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((jsonItem) => TvShowModel.fromJson(jsonItem)).toList();
    } else {
      throw Exception("Gagal memuat data TV Shows");
    }
  }

  // Mengembalikan satu object TvShowModel untuk detail
  static Future<TvShowModel> loadDetailShow(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/shows/$id")); // [cite: 21]
    if (response.statusCode == 200) {
      return TvShowModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Gagal memuat detail TV Show");
    }
  }
}