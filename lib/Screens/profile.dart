import 'package:quiz_app/utl/question_screen.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  List <String> selectedAnswers = [];

   Profile({super.key});
  @override
  State<Profile> createState() => _ProfileState();
}

void answerQuestion(String answer) {
  print('Answer: $answer');
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return QuestionScreen(
      onSelectAnswer: answerQuestion, // ✅ your function that takes a String
    )
    ;
  }
}
