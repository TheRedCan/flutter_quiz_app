import 'package:flutter/material.dart';
import '../data/quiz_questions.dart';
import '../widgets/question_card.dart';
import '../widgets/result_dialog.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  bool _isAnswering = false;

  void _handleAnswer(int selectedIndex) {
    if (_isAnswering) return;
    setState(() => _isAnswering = true);

    final question = quizQuestions[_currentIndex];
    final isCorrect = selectedIndex == question.correctIndex;
    if (isCorrect) _score++;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isCorrect ? 'إجابة صحيحة!' : 'إجابة غلط'),
        backgroundColor: isCorrect ? Colors.green : Colors.red,
        duration: const Duration(milliseconds: 900),
      ),
    );

    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      final isLastQuestion = _currentIndex == quizQuestions.length - 1;
      if (isLastQuestion) {
        _showResultDialog();
      } else {
        setState(() {
          _currentIndex++;
          _isAnswering = false;
        });
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => ResultDialog(
        score: _score,
        totalQuestions: quizQuestions.length,
        onRetry: () {
          Navigator.of(context).pop();
          _resetQuiz();
        },
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _isAnswering = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = quizQuestions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz App'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: QuestionCard(
            key: ValueKey(_currentIndex),
            question: question,
            questionNumber: _currentIndex + 1,
            totalQuestions: quizQuestions.length,
            onAnswerSelected: _handleAnswer,
          ),
        ),
      ),
    );
  }
}
