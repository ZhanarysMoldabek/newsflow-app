import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';
import '../constants/api_constants.dart';

class NewsService {
  Future<NewsResponse> getTopHeadlines() async {
    final url = Uri.parse(
      '${ApiConstants.topHeadlinesEndpoint}?country=${ApiConstants.country}&category=${ApiConstants.category}&pageSize=${ApiConstants.pageSize}&apiKey=${ApiConstants.apiKey}',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return NewsResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load news: $e');
    }
  }
}