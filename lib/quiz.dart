import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/results_screen.dart';

class Quiz extends StatefulWidget{
 const  Quiz({super.key});

  State<Quiz> createState(){
    return _QuizState();
  }

}

class _QuizState extends State<Quiz> {

  List<String> selectedAnswers =[];
  var activeScreen = 'start-screen';
  // Widget? activeScreen;

  // @override
  // void initState() {
  //    activeScreen =  StartScreen(switchScreen);
  //   super.initState();
  // }

  void switchScreen(){
    setState(() {
      // activeScreen = const QuestionScreen();
      activeScreen = 'Question-screen';
    });
  }

    void chooseAnswer(String answer){
      selectedAnswers.add(answer);


      if (selectedAnswers.length == questions.length){
        setState(() {
          activeScreen = 'result-screen';
        });
      }
    }

    void restartQuiz(){
      setState(() {
        selectedAnswers = [];
        activeScreen = 'Question-screen';
      });
    }

  @override
  Widget build (context){
    Widget screenWidget = StartScreen(switchScreen);

    if(activeScreen == 'Question-screen'){
      screenWidget =  QuestionScreen(onSelectAnswer: chooseAnswer);
    }

    if(activeScreen =='result-screen'){
      screenWidget = ResultScreen(chosenAnswers: selectedAnswers, onRestart: restartQuiz,);
    }
   return MaterialApp(
      home: Scaffold

      (
        body:Container(
           decoration: BoxDecoration(
     gradient: LinearGradient(
      colors:[const Color.fromARGB(255, 78, 18, 181), Colors.deepPurple],
      begin: Alignment.topLeft,end: Alignment.bottomRight)
           ),
           child: screenWidget,
      // ),child: activeScreen =='start-screen'
      // ?StartScreen(switchScreen)
      // :const QuestionScreen(),
      ),
      ),
   );

}
}
