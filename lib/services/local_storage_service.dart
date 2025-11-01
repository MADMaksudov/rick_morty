import 'package:hive_flutter/hive_flutter.dart';
import '../models/character.dart';

class LocalStorageService {
  static const String charactersBoxName = 'characters';
  static const String favoritesBoxName = 'favorites';
  static const String settingsBoxName = 'settings';

  // Initialize Hive
  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(CharacterAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(LocationAdapter());
    }

    // Open boxes
    await Hive.openBox<Character>(charactersBoxName);
    await Hive.openBox<int>(favoritesBoxName);
    await Hive.openBox(settingsBoxName);
  }

  // Characters cache operations
  Future<void> cacheCharacters(List<Character> characters) async {
    final box = Hive.box<Character>(charactersBoxName);
    for (var character in characters) {
      await box.put(character.id, character);
    }
  }

  List<Character> getCachedCharacters() {
    final box = Hive.box<Character>(charactersBoxName);
    return box.values.toList();
  }

  Character? getCachedCharacter(int id) {
    final box = Hive.box<Character>(charactersBoxName);
    return box.get(id);
  }

  // Favorites operations
  Future<void> addToFavorites(int characterId) async {
    final box = Hive.box<int>(favoritesBoxName);
    if (!box.containsKey(characterId)) {
      await box.put(characterId, characterId);
    }
  }

  Future<void> removeFromFavorites(int characterId) async {
    final box = Hive.box<int>(favoritesBoxName);
    await box.delete(characterId);
  }

  bool isFavorite(int characterId) {
    final box = Hive.box<int>(favoritesBoxName);
    return box.containsKey(characterId);
  }

  List<int> getFavoriteIds() {
    final box = Hive.box<int>(favoritesBoxName);
    return box.values.toList();
  }

  List<Character> getFavoriteCharacters() {
    final favoriteIds = getFavoriteIds();
    final charactersBox = Hive.box<Character>(charactersBoxName);

    return favoriteIds
        .map((id) => charactersBox.get(id))
        .where((character) => character != null)
        .cast<Character>()
        .toList();
  }

  // Settings operations
  Future<void> setDarkMode(bool isDark) async {
    final box = Hive.box(settingsBoxName);
    await box.put('darkMode', isDark);
  }

  bool getDarkMode() {
    final box = Hive.box(settingsBoxName);
    return box.get('darkMode', defaultValue: false) as bool;
  }

  // Clear all data
  Future<void> clearAll() async {
    await Hive.box<Character>(charactersBoxName).clear();
    await Hive.box<int>(favoritesBoxName).clear();
  }
}
