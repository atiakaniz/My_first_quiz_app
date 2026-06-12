import 'package:flutter/material.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int score = 0;
  bool isAnswered = false;
  int? selectedAnswerIndex;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Choose the correct sentence.",
      "options": [
        "She go to school every day.",
        "She goes to school every day.",
        "She going to school every day.",
        "She gone to school every day."
      ],
      "answer": 1,
    },
    {
      "question": "Which word is a noun?",
      "options": [
        "Beautiful",
        "Quickly",
        "Happiness",
        "Run"
      ],
      "answer": 2,
    },
    {
      "question": "Choose the correct form: He _____ playing football.",
      "options": [
        "is",
        "are",
        "am",
        "be"
      ],
      "answer": 0,
    },
    {
      "question": "What is the past tense of 'eat'?",
      "options": [
        "Eated",
        "Eating",
        "Ate",
        "Eats"
      ],
      "answer": 2,
    },
    {
      "question": "Choose the correct article: I saw _____ elephant.",
      "options": [
        "a",
        "an",
        "the",
        "no article"
      ],
      "answer": 1,
    },
    {
      "question": "Which one is an adjective?",
      "options": [
        "Slowly",
        "Teacher",
        "Beautiful",
        "Dance"
      ],
      "answer": 2,
    },
    {
      "question": "Identify the pronoun.",
      "options": [
        "Table",
        "He",
        "Running",
        "Blue"
      ],
      "answer": 1,
    },
    {
      "question": "Complete the sentence: They _____ happy yesterday.",
      "options": [
        "was",
        "is",
        "were",
        "are"
      ],
      "answer": 2,
    },
    {
      "question": "Which sentence is in future tense?",
      "options": [
        "I play cricket.",
        "I played cricket.",
        "I will play cricket.",
        "I am playing cricket."
      ],
      "answer": 2,
    },
    {
      "question": "Choose the correct preposition: The book is _____ the table.",
      "options": [
        "on",
        "at",
        "into",
        "between"
      ],
      "answer": 0,
    },
  ];

  void checkAnswer(int index) {
    if (isAnswered) return;

    setState(() {
      selectedAnswerIndex = index;
      isAnswered = true;

      if (index == questions[currentQuestionIndex]["answer"]) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        isAnswered = false;
        selectedAnswerIndex = null;
      });
    } else {
      showResultScreen();
    }
  }

  void restartQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      score = 0;
      isAnswered = false;
      selectedAnswerIndex = null;
    });

    Navigator.pop(context);
  }

  void showResultScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          score: score,
          totalQuestions: questions.length,
        ),
      ),
    ).then((_) {
      setState(() {
        currentQuestionIndex = 0;
        score = 0;
        isAnswered = false;
        selectedAnswerIndex = null;
      });
    });
  }

  Color getOptionColor(int index) {
    if (!isAnswered) return Colors.white;

    final correctAnswer = questions[currentQuestionIndex]["answer"];

    if (index == correctAnswer) {
      return Colors.green.shade300;
    } else if (index == selectedAnswerIndex) {
      return Colors.red.shade300;
    }

    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("English Grammar Quiz"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / questions.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(20),
            ),

            const SizedBox(height: 25),

            Text(
              "Question ${currentQuestionIndex + 1}/${questions.length}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              question["question"],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ...List.generate(question["options"].length, (index) {
              return GestureDetector(
                onTap: () => checkAnswer(index),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: getOptionColor(index),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.deepPurple.shade100,
                    ),
                  ),
                  child: Text(
                    question["options"][index],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isAnswered ? nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  currentQuestionIndex == questions.length - 1
                      ? "Finish Quiz"
                      : "Next Question",
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}