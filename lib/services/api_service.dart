import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/course.dart';

class ApiService {
  static const String baseUrl = 'https://udemy-paid-courses-for-free.p.rapidapi.com';
  static const String apiKey = '9e3c362234msh82f82b2975093c9p19a713jsn8c7c37be92e0';
  static const String host = 'udemy-paid-courses-for-free.p.rapidapi.com';

  static Map<String, String> get _headers => {
    'X-RapidAPI-Key': apiKey,
    'X-RapidAPI-Host': host,
    'Content-Type': 'application/json',
  };


  static Future<CourseResponse> getCourses({
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/courses')
          .replace(queryParameters: {
        'page': page.toString(),
        'page_size': pageSize.toString(),
      });

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return CourseResponse.fromJson(data);
      } else {
        throw Exception('Failed to load courses: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching courses: $e');
    }
  }

  static Future<CourseResponse> searchCourses({
    required String query,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/courses/search')
          .replace(queryParameters: {
        'query': query,
        'page': page.toString(),
        'page_size': pageSize.toString(),
      });

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return CourseResponse.fromJson(data);
      } else {
        throw Exception('Failed to search courses: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching courses: $e');
    }
  }
}
