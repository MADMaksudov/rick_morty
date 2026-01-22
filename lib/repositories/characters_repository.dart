import '../models/api_response.dart';
import '../models/character.dart';
import '../services/api_service_interface.dart';
import '../services/local_storage_service_interface.dart';

abstract class ICharactersRepository {
  Future<ApiResponse> getCharacters({int page = 1});
  Future<Character> getCharacterById(int id);
  List<Character> getCachedCharacters();
  Character? getCachedCharacter(int id);
  Future<void> cacheCharacters(List<Character> characters);
  bool isFavorite(int characterId);
}

class CharactersRepository implements ICharactersRepository {
  final IApiService _apiService;
  final ILocalStorageService _storageService;

  CharactersRepository({
    required IApiService apiService,
    required ILocalStorageService storageService,
  })  : _apiService = apiService,
        _storageService = storageService;

  @override
  Future<ApiResponse> getCharacters({int page = 1}) async {
    return await _apiService.getCharacters(page: page);
  }

  @override
  Future<Character> getCharacterById(int id) async {
    return await _apiService.getCharacterById(id);
  }

  @override
  List<Character> getCachedCharacters() {
    return _storageService.getCachedCharacters();
  }

  @override
  Character? getCachedCharacter(int id) {
    return _storageService.getCachedCharacter(id);
  }

  @override
  Future<void> cacheCharacters(List<Character> characters) async {
    await _storageService.cacheCharacters(characters);
  }

  @override
  bool isFavorite(int characterId) {
    return _storageService.isFavorite(characterId);
  }
}
