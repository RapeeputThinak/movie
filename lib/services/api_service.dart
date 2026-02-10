import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  static Future<List<Movie>> fetchMovies() async {
    final response = await http.get(
      Uri.parse('https://api.tvmaze.com/shows'),
    );

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('โหลดหนังไม่สำเร็จ');
    }
  }
}
