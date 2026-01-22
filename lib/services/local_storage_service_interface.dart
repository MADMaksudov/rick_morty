import '../models/character.dart';

abstract class ILocalStorageService {
  Future<void> cacheCharacters(List<Character> characters);
  List<Character> getCachedCharacters();
  Character? getCachedCharacter(int id);

  Future<void> addToFavorites(int characterId);
  Future<void> removeFromFavorites(int characterId);
  bool isFavorite(int characterId);
  List<int> getFavoriteIds();
  List<Character> getFavoriteCharacters();

  Future<void> setDarkMode(bool isDark);
  bool getDarkMode();

  Future<void> clearAll();
}
