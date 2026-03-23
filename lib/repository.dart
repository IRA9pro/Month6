import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:month6/question_model.dart';

@injectable
class Repository {
  final _dio = Dio();

  Future<Map<String, String>> getCategories() async {
    try {
      final response = await _dio.get('https://opentdb.com/api_category.php');
      final List<dynamic> categories = response.data['trivia_categories'];
      final Map<String, String> categoryMap = {'All': ''};
      for (var cat in categories) {
        categoryMap[cat['name']] = cat['id'].toString();
      }
      return categoryMap;
    } catch (e) {
      return {'All': ''};
    }
  }

  Future<List<QuestionModel>> getQuiz({
    int amount = 10,
    String? category,
    String? difficulty,
  }) async {
    try {
      String url = 'https://opentdb.com/api.php?amount=$amount&type=multiple';
      if (category != null && category.isNotEmpty) url += '&category=$category';
      if (difficulty != null && difficulty != 'all') url += '&difficulty=$difficulty';

      final response = await _dio.get(url);
      final Map<String, dynamic> data = response.data;
      final List<dynamic> results = data['results'];
      
      return results
          .map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }
}
