import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/character.dart';
import '../../repositories/favorites_repository.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final IFavoritesRepository _repository;
  SortBy _currentSortBy = SortBy.name;

  FavoritesBloc({
    required IFavoritesRepository repository,
  })  : _repository = repository,
        super(const FavoritesInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
    on<ChangeSortBy>(_onChangeSortBy);

    add(const LoadFavorites());
  }

  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      emit(const FavoritesLoading());
      final favorites = _repository.getFavoriteCharacters();
      final sortedFavorites = _sortFavorites(favorites, _currentSortBy);

      emit(FavoritesLoaded(
        favorites: sortedFavorites,
        sortBy: _currentSortBy,
      ));
    } catch (e) {
      emit(FavoritesError(message: e.toString()));
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      final isFavorite = _repository.isFavorite(event.character.id);

      if (isFavorite) {
        await _repository.removeFromFavorites(event.character.id);
      } else {
        await _repository.addToFavorites(event.character.id);
        event.character.isFavorite = true;
      }

      add(const LoadFavorites());
    } catch (e) {
      emit(FavoritesError(message: e.toString()));
    }
  }

  void _onChangeSortBy(
    ChangeSortBy event,
    Emitter<FavoritesState> emit,
  ) {
    _currentSortBy = event.sortBy;

    if (state is FavoritesLoaded) {
      final currentState = state as FavoritesLoaded;
      final sortedFavorites = _sortFavorites(currentState.favorites, _currentSortBy);

      emit(currentState.copyWith(
        favorites: sortedFavorites,
        sortBy: _currentSortBy,
      ));
    }
  }

  List<Character> _sortFavorites(List<Character> favorites, SortBy sortBy) {
    final sorted = List<Character>.from(favorites);

    switch (sortBy) {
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

  bool isFavorite(int characterId) {
    return _repository.isFavorite(characterId);
  }
}
