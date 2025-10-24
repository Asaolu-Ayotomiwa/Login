import 'package:quiz_app/models/answer_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:flutter/material.dart';

class QuestionScreen extends StatefulWidget {
  final void Function(String answer) onSelectAnswer;
  const QuestionScreen({required this.onSelectAnswer, super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  var currentQuestionIndex = 0;

  void answerQuestion() {
    // Avoid going out of range
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    }
    // Optionally, you could trigger something here when it's the last question
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];

    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            currentQuestion.text,
            style: GoogleFonts.lato(
              color: Color.fromARGB(255, 201, 230, 250),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ...currentQuestion.getShuffledAnswers().map((answer) {
            return AnswerButton(
              answerText: answer,
              onTap: () {
                widget.onSelectAnswer(answer); // ✅ Send answer to parent
                answerQuestion();              // ✅ Show next question
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}

//   answerQuestion() {
//     //currentQuestionIndex = currentQuestionIndex + 1;
//     // currentQuestionIndex += 1;
//     setState(() {
//       currentQuestionIndex++; // increments the value by 1
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     final currentQuestion = questions[currentQuestionIndex];
//
//     return Padding(
//       padding: const EdgeInsets.all(40),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Text(
//             currentQuestion.text,
//             style: GoogleFonts.lato(
//               color: Color.fromARGB(255, 201, 230, 250),
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(
//             height: 30,
//           ),
//           ...currentQuestion.getShuffledAnswers().map((answer) {
//             // return QuestionScreen(
//             //     onSelectAnswer: onSelectedAnswer,
//             return AnswerButton(
//               answerText: answer,
//               onTap: () {
//                 widget.onSelectAnswer(answer);
//               },
//             );
//           })
//         ],
//       ),
//     );
//   }
// }
