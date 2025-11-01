import 'package:flutter/foundation.dart';
import '../models/character.dart';
import '../services/local_storage_service.dart';

enum SortBy { name, status, species }

class FavoritesProvider with ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();

  List<Character> _favorites = [];
  SortBy _sortBy = SortBy.name;

  List<Character> get favorites => _sortedFavorites();
  SortBy get sortBy => _sortBy;

  FavoritesProvider() {
    loadFavorites();
  }

  void loadFavorites() {
    _favorites = _storageService.getFavoriteCharacters();
    notifyListeners();
  }

  Future<void> toggleFavorite(Character character) async {
    final isFavorite = _storageService.isFavorite(character.id);

    if (isFavorite) {
      await _storageService.removeFromFavorites(character.id);
      _favorites.removeWhere((c) => c.id == character.id);
    } else {
      await _storageService.addToFavorites(character.id);
      character.isFavorite = true;
      _favorites.add(character);
    }

    notifyListeners();
  }

  bool isFavorite(int characterId) {
    return _storageService.isFavorite(characterId);
  }

  void setSortBy(SortBy sortBy) {
    _sortBy = sortBy;
    notifyListeners();
  }

  List<Character> _sortedFavorites() {
    final sorted = List<Character>.from(_favorites);

    switch (_sortBy) {
      case SortBy.name:
        sorted.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortBy.status:
        sorted.sort((a, b) => a.status.compareTo(b.status));
        break;
      case SortBy.species:
        sorted.sort((a, b) => a.species.compareTo(b.species));
        break;
    }

    return sorted;
  }
}
