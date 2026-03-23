import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:month6/history_model.dart';
import 'package:month6/result_screen.dart';

import 'cubit/quiz_cubit.dart';
import 'injection.dart';

class QuizScreen extends StatefulWidget {
  final int amount;
  final String? category;
  final String? difficulty;
  final String? categoryName;

  const QuizScreen({
    super.key,
    this.amount = 10,
    this.category,
    this.difficulty,
    this.categoryName,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final QuizCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = getIt<QuizCubit>();
    cubit.getQuiz(
      amount: widget.amount,
      category: widget.category,
      difficulty: widget.difficulty,
      categoryName: widget.categoryName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      bloc: cubit,
      builder: (context, state) {
        if (state.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
            ),
          );
        }

        if (state.error != null) {
          return Scaffold(
            body: Center(child: Text("Error: ${state.error}")),
          );
        }

        if (state.isFinished) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            String displayCategory = (state.selectedCategoryName == null || state.selectedCategoryName == 'All')
                ? 'Mixed'
                : state.selectedCategoryName!;

            final historyItem = HistoryItem(
              category: displayCategory,
              difficulty: widget.difficulty?.toUpperCase() ?? 'ALL',
              correctAnswers: state.correctCount,
              totalQuestions: state.questions.length,
              date: DateTime.now(),
              questions: state.questions,
              userAnswers: state.userAnswers,
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ResultScreen(historyItem: historyItem)),
            );
          });
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (state.questions.isEmpty) {
          return const Scaffold(
            body: Center(child: Text("No questions found")),
          );
        }

        final question = state.questions[state.currentIndex];
        final progress = state.currentIndex / state.questions.length;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            leading: const BackButton(color: Colors.black),
            elevation: 0,
            backgroundColor: Colors.white,
            title: Text(
              "Time: ${state.elapsedTime.inMinutes}:${(state.elapsedTime.inSeconds % 60).toString().padLeft(2, '0')}",
              style: const TextStyle(color: Colors.black, fontSize: 16),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                Text(
                  _decodeHtml(question.category),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: const Color(0xFFE0E0E0),
                        color: const Color(0xFF6C63FF),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${state.currentIndex}/${state.questions.length}",
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                Text(
                  _decodeHtml(question.question),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: ListView.separated(
                    itemCount: state.currentAnswers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final answer = state.currentAnswers[index];
                      return _buildAnswerButton(answer, state, question.correctAnswer);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: TextButton(
                    onPressed: state.isLocked ? null : () => cubit.skipQuestion(),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFFF7088),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(120, 45),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Skip",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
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

  Widget _buildAnswerButton(
    String answer,
    QuizState state,
    String correctAnswer,
  ) {
    final decodedCorrectAnswer = _decodeHtml(correctAnswer);
    final isSelected = state.selectedAnswer == answer;
    final isCorrect = answer == decodedCorrectAnswer;

    Color borderColor = const Color(0xFF6C63FF);
    Color backgroundColor = Colors.white;

    if (state.isLocked) {
      if (isCorrect) {
        backgroundColor = Colors.green.shade100;
        borderColor = Colors.green;
      } else if (isSelected) {
        backgroundColor = Colors.red.shade100;
        borderColor = Colors.red;
      }
    }

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 55),
        backgroundColor: backgroundColor,
        side: BorderSide(color: borderColor, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: state.isLocked ? null : () => cubit.selectAnswer(answer),
      child: Text(
        answer,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
