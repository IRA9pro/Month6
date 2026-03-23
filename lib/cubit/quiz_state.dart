part of 'quiz_cubit.dart';

class QuizState {
  final bool isLoading;
  final String? error;
  final List<QuestionModel> questions;
  final int currentIndex;
  final bool isLocked;
  final int correctCount;
  final int incorrectCount;
  final String? selectedAnswer;
  final bool isFinished;
  final Duration elapsedTime;
  final List<String> currentAnswers;
  final List<String?> userAnswers;
  final String? selectedCategoryName; // Track the category name for history

  QuizState({
    this.isLoading = false,
    this.error,
    this.questions = const [],
    this.currentIndex = 0,
    this.isLocked = false,
    this.correctCount = 0,
    this.incorrectCount = 0,
    this.selectedAnswer,
    this.isFinished = false,
    this.elapsedTime = Duration.zero,
    this.currentAnswers = const [],
    this.userAnswers = const [],
    this.selectedCategoryName,
  });

  QuizState copyWith({
    bool? isLoading,
    String? error,
    List<QuestionModel>? questions,
    int? currentIndex,
    bool? isLocked,
    int? correctCount,
    int? incorrectCount,
    String? selectedAnswer,
    bool? isFinished,
    Duration? elapsedTime,
    List<String>? currentAnswers,
    List<String?>? userAnswers,
    String? selectedCategoryName,
  }) {
    return QuizState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      isLocked: isLocked ?? this.isLocked,
      correctCount: correctCount ?? this.correctCount,
      incorrectCount: incorrectCount ?? this.incorrectCount,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
      isFinished: isFinished ?? this.isFinished,
      elapsedTime: elapsedTime ?? this.elapsedTime,
      currentAnswers: currentAnswers ?? this.currentAnswers,
      userAnswers: userAnswers ?? this.userAnswers,
      selectedCategoryName: selectedCategoryName ?? this.selectedCategoryName,
    );
  }
}
