import 'dart:convert';
import 'package:month6/question_model.dart';

class HistoryItem {
  final String category;
  final String difficulty;
  final int correctAnswers;
  final int totalQuestions;
  final DateTime date;
  final List<QuestionModel> questions;
  final List<String?> userAnswers;

  HistoryItem({
    required this.category,
    required this.difficulty,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.date,
    required this.questions,
    required this.userAnswers,
  });

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'difficulty': difficulty,
      'correctAnswers': correctAnswers,
      'totalQuestions': totalQuestions,
      'date': date.toIso8601String(),
      'questions': questions.map((x) => x.toJson()).toList(),
      'userAnswers': userAnswers,
    };
  }

  factory HistoryItem.fromMap(Map<String, dynamic> map) {
    return HistoryItem(
      category: map['category'] ?? '',
      difficulty: map['difficulty'] ?? '',
      correctAnswers: map['correctAnswers']?.toInt() ?? 0,
      totalQuestions: map['totalQuestions']?.toInt() ?? 0,
      date: DateTime.parse(map['date']),
      questions: List<QuestionModel>.from(
          map['questions']?.map((x) => QuestionModel.fromJson(x))),
      userAnswers: List<String?>.from(map['userAnswers']),
    );
  }

  String toJson() => json.encode(toMap());

  factory HistoryItem.fromJson(String source) =>
      HistoryItem.fromMap(json.decode(source));
}
