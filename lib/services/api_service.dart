import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';
import '../models/api_response.dart';
import 'api_service_interface.dart';

class ApiService implements IApiService {
  static const String baseUrl = 'https://rickandmortyapi.com/api';

  @override
  Future<ApiResponse> getCharacters({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/character/?page=$page'),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return ApiResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to load characters: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load characters: $e');
    }
  }

  @override
  Future<Character> getCharacterById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/character/$id'));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return Character.fromJson(jsonData);
      } else {
        throw Exception('Failed to load character: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load character: $e');
    }
  }
}
