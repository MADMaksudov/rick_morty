import 'package:equatable/equatable.dart';
import '../../models/character.dart';

abstract class CharactersState extends Equatable {
  const CharactersState();

  @override
  List<Object?> get props => [];
}

class CharactersInitial extends CharactersState {
  const CharactersInitial();
}

class CharactersLoading extends CharactersState {
  final List<Character> characters;
  final bool isFirstFetch;

  const CharactersLoading({
    this.characters = const [],
    this.isFirstFetch = true,
  });

  @override
  List<Object?> get props => [characters, isFirstFetch];
}

class CharactersLoaded extends CharactersState {
  final List<Character> characters;
  final bool hasMore;
  final bool isOffline;

  const CharactersLoaded({
    required this.characters,
    required this.hasMore,
    this.isOffline = false,
  });

  @override
  List<Object?> get props => [characters, hasMore, isOffline];

  CharactersLoaded copyWith({
    List<Character>? characters,
    bool? hasMore,
    bool? isOffline,
  }) {
    return CharactersLoaded(
      characters: characters ?? this.characters,
      hasMore: hasMore ?? this.hasMore,
      isOffline: isOffline ?? this.isOffline,
    );
  }
}

class CharactersError extends CharactersState {
  final String message;
  final List<Character> characters;
  final bool isOffline;

  const CharactersError({
    required this.message,
    this.characters = const [],
    this.isOffline = false,
  });

  @override
  List<Object?> get props => [message, characters, isOffline];
}
