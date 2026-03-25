part of 'character_cubit.dart';

class CharacterState {
  final bool? isLoading;
  final String? error;
  final List<CharacterModel>? list;

  CharacterState({this.isLoading, this.error, this.list});

  CharacterState copyWith({
    bool? isLoading,
    String? error,
    List<CharacterModel>? list,
  }) {
    return CharacterState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      list: list ?? this.list,
    );
  }
}
