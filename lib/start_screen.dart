import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {

  const StartScreen(this.startQuiz,{super.key});

  final void Function() startQuiz;
  @override
  Widget build( context) {
    // TODO: implement build
    return Center(child: Column(mainAxisSize: MainAxisSize.min,
      children: [
          Image.asset('assets/quiz-logo.png',width: 300,color: const Color.fromARGB(130, 255, 255, 255),),
      // Opacity(
      //   opacity: 0.5,
      //   child: Image.asset('assets/quiz-logo.png',width: 300)),
      const SizedBox(height: 50),
      Text("Learn Flutter the fun way!",
       style:GoogleFonts.lato(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
         ),
         const SizedBox(height: 30),
         OutlinedButton.icon(
              onPressed: () {
                startQuiz();
              }, 
              style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white),
              icon: Icon(Icons.arrow_right_alt_rounded),
              label:Text('Start Quiz'),
              ),

    
    ],),);
  }
}