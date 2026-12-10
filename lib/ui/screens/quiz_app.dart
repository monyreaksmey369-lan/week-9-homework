import 'package:flutter/material.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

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
  String acticeScreen = 'welcome';
  int currIndex = 0;
  List<String> userAnswers = [];
  void onStartPressed(BuildContext context) {
    // todo: Navigate to the question screen
    setState(() {
      currIndex = 0;
      acticeScreen = 'question';
      userAnswers.clear();
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    userAnswers.add(answer);

    setState(() {
      if (currIndex < widget.quizService.quiz.questions.length - 1) {
        currIndex++;
      } else {
        acticeScreen = 'result';
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      currIndex = 0;
      acticeScreen = 'welcome';
      userAnswers.clear();
    });
  }

  Widget buildScreen(BuildContext context) {
    if (acticeScreen == 'question') {
      return QuestionScreen(
        question: widget.quizService.quiz.questions[currIndex],
        onAnswerSelected: onAnswerSelected,
      );
    } else if (acticeScreen == 'result') {
      return ResultScreen(
        onReStartPressed: onReStartPressed,
        question: widget.quizService.quiz.questions,
        userAnw: userAnswers,
      );
    }
    return WelcomeScreen(
      title: widget.quizService.quiz.title,
      onStartPresssed: () => onStartPressed(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: buildScreen(context),
          // child: WelcomeScreen(
          //   title: widget.quizService.quiz.title,
          //   onStartPresssed: () => onStartPressed(context),
          // ),
        ),
      ),
    );
  }
}
