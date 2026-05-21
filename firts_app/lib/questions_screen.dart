import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:firts_app/answer_button.dart';
import 'package:firts_app/data/questions.dart';


class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  final void Function(String answer, List questions) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;
  late List shuffledQuestions;

  @override
  void initState() {
    super.initState();

    shuffledQuestions = List.of(questions);
    shuffledQuestions.shuffle();
    shuffledQuestions = shuffledQuestions.take(10).toList();
  }

  void answerQuestion(String answer) {
    widget.onSelectAnswer(answer, shuffledQuestions);

    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = shuffledQuestions[currentQuestionIndex];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),

              // Nomor soal
              Text(
                'Soal ${currentQuestionIndex + 1}/10',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // Pertanyaan
              Text(
                currentQuestion.text,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              // Jawaban
              ...currentQuestion.shuffledAnswers.map((answer) {
                return AnswerButton(
                  answerText: answer,
                  onTap: () {
                    answerQuestion(answer);
                  },
                  color: Colors.blue,
                  isDisabled: false,
                );
              }),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
