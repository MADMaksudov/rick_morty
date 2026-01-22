import '../models/character.dart';
import '../services/local_storage_service_interface.dart';

abstract class IFavoritesRepository {
  Future<void> addToFavorites(int characterId);
  Future<void> removeFromFavorites(int characterId);
  bool isFavorite(int characterId);
  List<int> getFavoriteIds();
  List<Character> getFavoriteCharacters();
}

class FavoritesRepository implements IFavoritesRepository {
  final ILocalStorageService _storageService;

  FavoritesRepository({
    required ILocalStorageService storageService,
  }) : _storageService = storageService;

  @override
  Future<void> addToFavorites(int characterId) async {
    await _storageService.addToFavorites(characterId);
  }

  @override
  Future<void> removeFromFavorites(int characterId) async {
    await _storageService.removeFromFavorites(characterId);
  }

  @override
  bool isFavorite(int characterId) {
    return _storageService.isFavorite(characterId);
  }

  @override
  List<int> getFavoriteIds() {
    return _storageService.getFavoriteIds();
  }

  @override
  List<Character> getFavoriteCharacters() {
    return _storageService.getFavoriteCharacters();
  }
}
