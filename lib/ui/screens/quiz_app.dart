import 'package:flutter/material.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  void onStartPressed(BuildContext context) {
    // todo: Navigate to the question screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            QuestionScreen(onAnswerSelected: onAnswerSelected),
      ),
    );
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: WelcomeScreen(
            title: widget.quizService.quiz.title,
            onStartPresssed: () => onStartPressed(context),
          ),
        ),
      ),
    );
  }
}
