import 'package:flutter/material.dart';
import 'package:month6/history_model.dart';

class HistoryDetailScreen extends StatelessWidget {
  final HistoryItem historyItem;

  const HistoryDetailScreen({super.key, required this.historyItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Answer Sheet',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(24),
        itemCount: historyItem.questions.length,
        separatorBuilder: (_, __) => const SizedBox(height: 24),
        itemBuilder: (context, index) {
          final question = historyItem.questions[index];
          final userAnswer = historyItem.userAnswers[index];
          final isCorrect = userAnswer == _decodeHtml(question.correctAnswer);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Question ${index + 1}:',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6C63FF),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _decodeHtml(question.question),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              _buildAnswerInfo(
                label: 'Your Answer:',
                value: userAnswer ?? 'Skipped',
                color: userAnswer == null
                    ? Colors.grey
                    : (isCorrect ? Colors.green : Colors.red),
              ),
              const SizedBox(height: 4),
              if (!isCorrect)
                _buildAnswerInfo(
                  label: 'Correct Answer:',
                  value: _decodeHtml(question.correctAnswer),
                  color: Colors.green,
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAnswerInfo({
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ],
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
}
