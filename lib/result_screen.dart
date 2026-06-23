import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';

import 'AppRoutes.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  // ---------------- LOGOUT ----------------
  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  // ---------------- SAVE SCORE ----------------
  Future<void> saveScore(int score, int total) async {
    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection("scores").add({
      "uid": user?.uid,
      "email": user?.email,
      "score": score,
      "total": total,
      "time": DateTime.now(),
    });
  }

  // ---------------- SHARE SCORE (NEW API) ----------------
  void shareScore(int score, int total) {
    SharePlus.instance.share(
      ShareParams(
        text:
        "🎉 Quiz Result!\n\n"
            "⭐ Score: $score / $total\n"
            "🔥 Can you beat my score?",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;

    final int score = args["score"];
    final int total = args["totalQuestions"];

    return Scaffold(
      backgroundColor: const Color(0xffF6F4FF),

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        title: const Text("Quiz Result"),
        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: logout,
          ),
        ],
      ),

      // ---------------- BODY ----------------
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // SCORE DISPLAY
              Text(
                "Score: $score / $total",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // SAVE SCORE BUTTON
              ElevatedButton(
                onPressed: () async {
                  await saveScore(score, total);
                  Get.snackbar("Success", "Score saved to Firebase!");
                },
                child: const Text("Save Score"),
              ),

              const SizedBox(height: 15),

              // SHARE SCORE BUTTON
              ElevatedButton.icon(
                onPressed: () {
                  shareScore(score, total);
                },
                icon: const Icon(Icons.share),
                label: const Text("Share Score"),
              ),

              const SizedBox(height: 15),

              // LOGOUT BUTTON
              ElevatedButton.icon(
                onPressed: logout,
                icon: const Icon(Icons.logout),
                label: const Text("Logout"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}