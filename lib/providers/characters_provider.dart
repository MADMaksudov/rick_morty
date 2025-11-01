import 'package:flutter/foundation.dart';
import '../models/character.dart';
import '../models/api_response.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';

class CharactersProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final LocalStorageService _storageService = LocalStorageService();

  List<Character> _characters = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String? _error;
  bool _isOffline = false;

  List<Character> get characters => _characters;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get error => _error;
  bool get isOffline => _isOffline;

  CharactersProvider() {
    _loadCachedCharacters();
    loadCharacters();
  }

  void _loadCachedCharacters() {
    _characters = _storageService.getCachedCharacters();
    notifyListeners();
  }

  Future<void> loadCharacters({bool refresh = false}) async {
    if (_isLoading) return;

    if (refresh) {
      _currentPage = 1;
      _characters = [];
      _hasMore = true;
      _error = null;
      _isOffline = false;
    }

    _isLoading = true;
    _error = null;
    _isOffline = false;
    notifyListeners();

    try {
      final ApiResponse response = await _apiService.getCharacters(
        page: _currentPage,
      );

      if (refresh) {
        _characters = response.results;
      } else {
        _characters.addAll(response.results);
      }

      // Update favorite status from local storage
      for (var character in _characters) {
        character.isFavorite = _storageService.isFavorite(character.id);
      }

      // Cache characters
      await _storageService.cacheCharacters(response.results);

      _hasMore = response.info.next != null;
      _currentPage++;
      _error = null;
      _isOffline = false;
    } catch (e) {
      _error = e.toString();

      // Determine if it's a network error (offline mode)
      final isNetworkError =
          e.toString().contains('SocketException') ||
          e.toString().contains('Failed host lookup') ||
          e.toString().contains('Network is unreachable') ||
          e.toString().contains('ClientException');

      if (isNetworkError) {
        _isOffline = true;
      }

      // If refresh failed and we have no data, try to load from cache
      if (refresh && _characters.isEmpty) {
        _loadCachedCharacters();
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadCharacters(refresh: true);
  }

  void updateCharacterFavoriteStatus(int characterId, bool isFavorite) {
    final index = _characters.indexWhere((c) => c.id == characterId);
    if (index != -1) {
      _characters[index].isFavorite = isFavorite;
      notifyListeners();
    }
  }

  Character? getCharacterById(int id) {
    try {
      return _characters.firstWhere((c) => c.id == id);
    } catch (e) {
      return _storageService.getCachedCharacter(id);
    }
  }
}
