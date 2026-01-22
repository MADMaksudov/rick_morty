import 'package:equatable/equatable.dart';
import '../../models/character.dart';
import 'favorites_event.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {
  const FavoritesInitial();
}

class FavoritesLoading extends FavoritesState {
  const FavoritesLoading();
}

class FavoritesLoaded extends FavoritesState {
  final List<Character> favorites;
  final SortBy sortBy;

  const FavoritesLoaded({
    required this.favorites,
    required this.sortBy,
  });

  @override
  List<Object?> get props => [favorites, sortBy];

  FavoritesLoaded copyWith({
    List<Character>? favorites,
    SortBy? sortBy,
  }) {
    return FavoritesLoaded(
      favorites: favorites ?? this.favorites,
      sortBy: sortBy ?? this.sortBy,
    );
  }
}

class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError({required this.message});

  @override
  List<Object?> get props => [message];
}
