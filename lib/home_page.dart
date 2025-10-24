import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatelessWidget {
  const Homepage( this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 0, 0, 0),
              Color.fromARGB(255, 0, 0, 0),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Opacity(
                opacity: 0.6,
                child: Image.asset(
                  'lib/Images/just.jpg',
                  width: 300,
                ),
              ),
              SizedBox(
                height: 0,
              ),
              Text(
                'Ask About Me!!!',
                style: GoogleFonts.lato(
                    color: Color.fromARGB(255, 97, 111, 120),
                    fontSize: 25,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 15,
              ),
              OutlinedButton.icon(
                onPressed: () {
                  startQuiz();
                },
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
                icon: Icon(
                  Icons.arrow_right_alt,
                  color: Color.fromARGB(255, 97, 111, 120),
                ),
                label: Text(
                  'Start Quiz',
                ),
              ),
            ],
          ),
        ),
    );
  }
}
