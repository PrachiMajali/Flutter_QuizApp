import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
 const AnswerButton({super.key,required this.answerText,required this.onTap});

  final String answerText;
  final void Function() onTap;
  @override
  Widget build(BuildContext context){
    return  Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ElevatedButton(
        onPressed: onTap, 
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          backgroundColor: const  Color.fromARGB(255, 43, 9, 101),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
          ),
        
        child: Text(answerText,textAlign: TextAlign.center, ),
        ),
    );
  }
}