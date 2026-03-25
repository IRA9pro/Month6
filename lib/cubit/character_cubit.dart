import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:month6/model/character_model.dart';
import 'package:month6/data/repository.dart';

part 'character_state.dart';

@Injectable()
@injectable
class CharacterCubit extends Cubit<CharacterState> {
  final Repository repository;

  CharacterCubit(this.repository) : super(CharacterState());

  String? nextPage;
  bool _loading = false;

  Future<void> getCharacter() async {
    if (_loading) return;
    _loading = true;
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final res = await repository.getCharacters();
      nextPage = res.info.next;
      emit(state.copyWith(isLoading: false, list: res.results));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    } finally {
      _loading = false;
    }
  }

  Future<void> getNextPage() async {
    if (_loading || nextPage == null) return;
    _loading = true;
    emit(state.copyWith(isLoading: true));
    try {
      final res = await repository.getCharacters(nextPage: nextPage);
      nextPage = res.info.next;
      emit(
        state.copyWith(
          isLoading: false,
          list: [...?state.list, ...res.results],
        ),
      );
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    } finally {
      _loading = false;
    }
  }
}
