import 'dart:async';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:month6/history_model.dart';
import 'package:month6/repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../question_model.dart';

part 'quiz_state.dart';

@Injectable()
class QuizCubit extends Cubit<QuizState> {
  final Repository repository;
  Timer? _timer;

  QuizCubit({required this.repository}) : super(QuizState());

  Future<void> getQuiz({
    int amount = 10,
    String? category,
    String? difficulty,
    String? categoryName,
  }) async {
    emit(state.copyWith(
      isLoading: true,
      isFinished: false,
      currentIndex: 0,
      correctCount: 0,
      incorrectCount: 0,
      elapsedTime: Duration.zero,
      error: null,
      userAnswers: List.filled(amount, null),
      selectedCategoryName: categoryName,
    ));
    try {
      final response = await repository.getQuiz(
        amount: amount,
        category: category,
        difficulty: difficulty,
      );
      
      if (response.isNotEmpty) {
        _startTimer();
        emit(state.copyWith(
          isLoading: false,
          questions: response,
          currentAnswers: _getShuffledAnswers(response[0]),
          userAnswers: List.filled(response.length, null),
        ));
      } else {
        emit(state.copyWith(isLoading: false, error: "No questions found"));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      emit(state.copyWith(elapsedTime: Duration(seconds: state.elapsedTime.inSeconds + 1)));
    });
  }

  List<String> _getShuffledAnswers(QuestionModel question) {
    final answers = [
      _decodeHtml(question.correctAnswer),
      ...question.incorrectAnswers.map((e) => _decodeHtml(e)),
    ];
    answers.shuffle();
    return answers;
  }

  String _decodeHtml(String text) {
    return text
        .replaceAll('&quot;', '"')
        .replaceAll('&#039;', "'")
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&deg;', '°')
        .replaceAll('&rsquo;', "'");
  }

  void selectAnswer(String answer) async {
    if (state.isLocked) return;

    final currentQuestion = state.questions[state.currentIndex];
    final decodedCorrectAnswer = _decodeHtml(currentQuestion.correctAnswer);
    final isCorrect = answer == decodedCorrectAnswer;

    final newUserAnswers = List<String?>.from(state.userAnswers);
    newUserAnswers[state.currentIndex] = answer;

    emit(state.copyWith(
      isLocked: true,
      selectedAnswer: answer,
      correctCount: isCorrect ? state.correctCount + 1 : state.correctCount,
      incorrectCount: !isCorrect ? state.incorrectCount + 1 : state.incorrectCount,
      userAnswers: newUserAnswers,
    ));

    await Future.delayed(const Duration(seconds: 2));

    if (state.currentIndex < state.questions.length - 1) {
      final nextIndex = state.currentIndex + 1;
      emit(state.copyWith(
        currentIndex: nextIndex,
        isLocked: false,
        selectedAnswer: null,
        currentAnswers: _getShuffledAnswers(state.questions[nextIndex]),
      ));
    } else {
      _timer?.cancel();
      await _saveToHistory();
      emit(state.copyWith(
        isFinished: true,
        isLocked: false,
      ));
    }
  }

  void skipQuestion() async {
    if (state.isLocked) return;

    final newUserAnswers = List<String?>.from(state.userAnswers);
    newUserAnswers[state.currentIndex] = null;

    if (state.currentIndex < state.questions.length - 1) {
      final nextIndex = state.currentIndex + 1;
      emit(state.copyWith(
        currentIndex: nextIndex,
        selectedAnswer: null,
        currentAnswers: _getShuffledAnswers(state.questions[nextIndex]),
        userAnswers: newUserAnswers,
      ));
    } else {
      _timer?.cancel();
      await _saveToHistory();
      emit(state.copyWith(isFinished: true, userAnswers: newUserAnswers));
    }
  }

  Future<void> _saveToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getStringList('quiz_history') ?? [];
    
    // Map "All" to "Mixed"
    String displayCategory = (state.selectedCategoryName == null || state.selectedCategoryName == 'All') 
        ? 'Mixed' 
        : state.selectedCategoryName!;

    final historyItem = HistoryItem(
      category: displayCategory,
      difficulty: 'All',
      correctAnswers: state.correctCount,
      totalQuestions: state.questions.length,
      date: DateTime.now(),
      questions: state.questions,
      userAnswers: state.userAnswers,
    );

    historyJson.insert(0, historyItem.toJson());
    await prefs.setStringList('quiz_history', historyJson);
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
