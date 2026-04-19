import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_summary/questions_summary.dart';

class ResultScreen extends StatelessWidget{
  const ResultScreen({super.key, required this.chosenAnswers,required this.onRestart,});
  final void Function() onRestart;
  final List<String> chosenAnswers;


  List<Map<String, Object>> getSummaryData(){
    final List<Map<String, Object>> summary =[];

    for (var i=0; i < chosenAnswers.length; i++){
      summary.add({
        'question_index' : i,
        'questions':questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswers[i],
      });
    }

    return summary;
  }


  Widget build(BuildContext context){
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data){
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
     child: Container(
      margin: const EdgeInsets.all(40),
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('You answered $numCorrectQuestions out of $numTotalQuestions quetions correctly',
          style: GoogleFonts.lato(color: const Color.fromARGB(255, 239, 202, 233),
          fontSize: 18,
          fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          QuestionSummary(summaryData),
          SizedBox(height: 30),
          TextButton.icon(onPressed: onRestart, icon: Icon(Icons.refresh),
          label: Text('Restart Quiz!', style: TextStyle(color: Colors.black38),),
           )

        ],
      )
      ),
      );

  }
}