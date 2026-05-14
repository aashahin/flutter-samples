import 'package:dio/dio.dart';
import 'package:news_v3/models/news_model.dart';

class NewsServices {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://newsapi.org/v2/',
    ),
  );

  Future<List<Articles>> getAllData({int limit = 10, int page = 1}) async {
    try {
      final response = await _dio.get(
        'everything',
        queryParameters: {
          'q': 'general',
          'pageSize': limit,
          'page': page,
          'apiKey': '785e4ec47a154938a548bb40fbf42d78',
        },
      );

      final newsModel = NewsModel.fromJson(response.data);

      return newsModel.articles;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}

final NewsServices news = NewsServices();

void main() {
  news.getAllData();
}
