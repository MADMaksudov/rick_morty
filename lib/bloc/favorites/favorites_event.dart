import 'package:equatable/equatable.dart';
import '../../models/character.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoritesEvent {
  const LoadFavorites();
}

class ToggleFavorite extends FavoritesEvent {
  final Character character;

  const ToggleFavorite({required this.character});

  @override
  List<Object?> get props => [character];
}

class ChangeSortBy extends FavoritesEvent {
  final SortBy sortBy;

  const ChangeSortBy({required this.sortBy});

  @override
  List<Object?> get props => [sortBy];
}

enum SortBy { name, status, species }
