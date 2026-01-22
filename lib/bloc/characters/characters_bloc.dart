import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/character.dart';
import '../../repositories/characters_repository.dart';
import 'characters_event.dart';
import 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final ICharactersRepository _repository;
  int _currentPage = 1;
  bool _hasMore = true;

  CharactersBloc({
    required ICharactersRepository repository,
  })  : _repository = repository,
        super(const CharactersInitial()) {
    on<LoadCharacters>(_onLoadCharacters);
    on<LoadMoreCharacters>(_onLoadMoreCharacters);
    on<RefreshCharacters>(_onRefreshCharacters);
    on<UpdateCharacterFavoriteStatus>(_onUpdateCharacterFavoriteStatus);

    add(const LoadCharacters());
  }

  Future<void> _onLoadCharacters(
    LoadCharacters event,
    Emitter<CharactersState> emit,
  ) async {
    final cachedCharacters = _repository.getCachedCharacters();
    if (cachedCharacters.isNotEmpty) {
      emit(CharactersLoaded(
        characters: cachedCharacters,
        hasMore: _hasMore,
      ));
    } else {
      emit(const CharactersLoading(isFirstFetch: true));
    }

    await _fetchCharacters(emit, isRefresh: false);
  }

  Future<void> _onLoadMoreCharacters(
    LoadMoreCharacters event,
    Emitter<CharactersState> emit,
  ) async {
    if (state is CharactersLoading || !_hasMore) return;

    final currentState = state;
    if (currentState is CharactersLoaded) {
      emit(CharactersLoading(
        characters: currentState.characters,
        isFirstFetch: false,
      ));
      await _fetchCharacters(emit, isRefresh: false);
    }
  }

  Future<void> _onRefreshCharacters(
    RefreshCharacters event,
    Emitter<CharactersState> emit,
  ) async {
    _currentPage = 1;
    _hasMore = true;
    emit(const CharactersLoading(isFirstFetch: true));
    await _fetchCharacters(emit, isRefresh: true);
  }

  Future<void> _fetchCharacters(
    Emitter<CharactersState> emit, {
    required bool isRefresh,
  }) async {
    try {
      final response = await _repository.getCharacters(page: _currentPage);

      List<Character> characters;
      if (isRefresh || state is! CharactersLoaded) {
        characters = response.results;
      } else {
        final currentState = state as CharactersLoaded;
        characters = [...currentState.characters, ...response.results];
      }

      for (var character in characters) {
        character.isFavorite = _repository.isFavorite(character.id);
      }

      await _repository.cacheCharacters(response.results);

      _hasMore = response.info.next != null;
      _currentPage++;

      emit(CharactersLoaded(
        characters: characters,
        hasMore: _hasMore,
        isOffline: false,
      ));
    } catch (e) {
      final isNetworkError = e.toString().contains('SocketException') ||
          e.toString().contains('Failed host lookup') ||
          e.toString().contains('Network is unreachable') ||
          e.toString().contains('ClientException');

      if (isRefresh) {
        final cachedCharacters = _repository.getCachedCharacters();
        if (cachedCharacters.isNotEmpty) {
          emit(CharactersLoaded(
            characters: cachedCharacters,
            hasMore: false,
            isOffline: isNetworkError,
          ));
          return;
        }
      }

      final currentCharacters = state is CharactersLoaded
          ? (state as CharactersLoaded).characters
          : <Character>[];

      emit(CharactersError(
        message: e.toString(),
        characters: currentCharacters,
        isOffline: isNetworkError,
      ));
    }
  }

  void _onUpdateCharacterFavoriteStatus(
    UpdateCharacterFavoriteStatus event,
    Emitter<CharactersState> emit,
  ) {
    if (state is CharactersLoaded) {
      final currentState = state as CharactersLoaded;
      final updatedCharacters = currentState.characters.map((character) {
        if (character.id == event.characterId) {
          character.isFavorite = event.isFavorite;
        }
        return character;
      }).toList();

      emit(currentState.copyWith(characters: updatedCharacters));
    }
  }
}
