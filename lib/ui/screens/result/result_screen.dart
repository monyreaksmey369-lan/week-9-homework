import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';

import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.onReStartPressed,
    required this.question,
    required this.userAnw,
  });

  final List<Question> question;
  final List<String> userAnw;
  final VoidCallback onReStartPressed;

  int get score {
    // To be replaced with actual score logic
    int result = 0;
    for (int i = 0; i < question.length; i++) {
      if (userAnw[i] == question[i].goodAnswer) {
        result++;
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "You got $score on ${question.length} questions !",
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),

          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}
