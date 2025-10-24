import 'package:quiz_app/utl/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/home_page.dart';
import 'package:quiz_app/utl/question_screen.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz(this.onSelectedAnswer, {super.key});

  final void Function(String answer) onSelectedAnswer;

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  final List<String> selectedAnswers = [];
  Widget? activeScreen;

  @override
  void initState() {
    super.initState();
    activeScreen = Homepage(switchScreen);
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = ResultScreen(
          chosenAnswers: selectedAnswers,
          onRestart: _restartQuiz,
        ); // show home again or any other widget
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      selectedAnswers.clear();
      activeScreen = Homepage(switchScreen); // or wherever you want to restart
    });
  }

  void switchScreen() {
    setState(() {
      activeScreen = QuestionScreen(
        onSelectAnswer: chooseAnswer, // pass the function properly
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Colors.purple,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 0, 0, 0),
                Color.fromARGB(255, 0, 0, 0),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: activeScreen,
        ),
      ),
    );
  }
}

// class _QuizState extends State<Quiz> {
//   final List<String> selectedAnswers = [];
//   Widget? activeScreen;
//   Widget? screenWidget;
//
//   @override
//   void initState() {
//     activeScreen = Homepage(switchScreen);
//     super.initState();
//     Widget screenWidget = const QuestionScreen(
//       onSelectAnswer: answerQuestion, // ✅ your function that takes a String
//     );
//     // or whatever widget you intend
//   }
//
//   void chooseAnswer(String answer) {
//     selectedAnswers.add(answer);
//
//     if (selectedAnswers.length == questions.length) {
//       setState(() {
//         String activeScreen = 'home-screen';
//       });
//     }
//   }
//
//   void switchScreen() {
//     setState(() {
//       activeScreen = QuestionScreen(
//         onSelectAnswer: answerQuestion, // ✅ your function that takes a String
//       )
//       ;
//      screenWidget = QuestionScreen(
//        onSelectAnswer: answerQuestion, // ✅ your function that takes a String
//      )
//       ;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       color: Colors.purple,
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color.fromARGB(255, 0, 0, 0),
//                 Color.fromARGB(255, 0, 0, 0),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//           child: activeScreen,
//         ),
//       ),
//     );
//   }
// }
