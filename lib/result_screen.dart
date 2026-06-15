import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'AppRoutes.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final arguments = Get.arguments;

    int score = arguments["score"];
    int totalQuestions = arguments["totalQuestions"];

    double percentage = (score / totalQuestions) * 100;

    String message;
    IconData icon;

    if (percentage >= 80) {
      message = "Excellent!";
      icon = Icons.emoji_events;
    } else if (percentage >= 60) {
      message = "Good Job!";
      icon = Icons.thumb_up;
    } else {
      message = "Keep Practicing!";
      icon = Icons.menu_book;
    }

    return Scaffold(
      backgroundColor: const Color(0xffF6F4FF),

      appBar: AppBar(
        title: const Text("Quiz Result"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Icon(
                icon,
                size: 100,
                color: Colors.deepPurple,
              ),

              const SizedBox(height: 20),

              Text(
                message,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "Your Score",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey.shade700,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "$score / $totalQuestions",
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "${percentage.toStringAsFixed(0)}%",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {

                    Get.offAllNamed(
                      AppRoutes.QUIZSCREEN,
                    );

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "Play Again",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}