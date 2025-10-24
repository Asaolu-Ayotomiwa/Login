import 'package:flutter/material.dart';
import 'package:quiz_app/utl/quiz.dart';

void main() {
  runApp(MyApp()); // ✅ Correct root widget
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Quiz((selectedAnswer) {
        // ✅ Handle the answer selected from quiz
        print('Selected answer: $selectedAnswer');
      }),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:adv_basics/utl/quiz.dart';
//
// void main() {
//   runApp(Quiz());
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   @override
//   Widget build(BuildContext context) {
//     return Quiz();
//   }
// }
