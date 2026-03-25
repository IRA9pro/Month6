import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../model/response_model.dart';

@Injectable()
class Repository {
  Future<ResponseModel> getCharacters({String? nextPage}) async {
    final dio = Dio();
    final response = await dio.get(nextPage ?? 'https://rickandmortyapi.com/api/character');
    return ResponseModel.fromJson(response.data);
  }
}
