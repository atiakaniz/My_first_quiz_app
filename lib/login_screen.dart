import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'AppRoutes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  final FirebaseAuth auth = FirebaseAuth.instance;

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  // ---------------- LOGIN ----------------
  Future<void> login() async {
    try {
      final email = emailController.text.trim();
      final password = passController.text.trim();

      if (email.isEmpty || password.isEmpty) {
        Get.snackbar("Error", "Email & Password required");
        return;
      }

      await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      Get.snackbar("Success", "Login successful");

      Get.offAllNamed(AppRoutes.QUIZ);
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Failed", e.message ?? e.code);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // ---------------- REGISTER ----------------
  Future<void> register() async {
    try {
      final email = emailController.text.trim();
      final password = passController.text.trim();

      print("EMAIL => $email");
      print("PASS => $password");

      if (email.isEmpty || password.isEmpty) {
        Get.snackbar("Error", "Email & Password required");
        return;
      }

      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      Get.snackbar("Success", "Account created");

      Get.offAllNamed(AppRoutes.QUIZ);
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Firebase Error", e.message ?? e.code);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F4FF),
      appBar: AppBar(
        title: const Text("Login / Register"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            // EMAIL
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // PASSWORD
            TextField(
              controller: passController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            // LOGIN BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                ),
                child: const Text("Login"),
              ),
            ),

            const SizedBox(height: 10),

            // REGISTER BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: register,
                child: const Text("Register"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}