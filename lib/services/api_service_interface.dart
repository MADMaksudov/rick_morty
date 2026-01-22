import '../models/api_response.dart';
import '../models/character.dart';

abstract class IApiService {
  Future<ApiResponse> getCharacters({int page = 1});
  Future<Character> getCharacterById(int id);
}
