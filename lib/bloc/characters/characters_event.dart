import 'package:equatable/equatable.dart';

abstract class CharactersEvent extends Equatable {
  const CharactersEvent();

  @override
  List<Object?> get props => [];
}

class LoadCharacters extends CharactersEvent {
  const LoadCharacters();
}

class LoadMoreCharacters extends CharactersEvent {
  const LoadMoreCharacters();
}

class RefreshCharacters extends CharactersEvent {
  const RefreshCharacters();
}

class UpdateCharacterFavoriteStatus extends CharactersEvent {
  final int characterId;
  final bool isFavorite;

  const UpdateCharacterFavoriteStatus({
    required this.characterId,
    required this.isFavorite,
  });

  @override
  List<Object?> get props => [characterId, isFavorite];
}
