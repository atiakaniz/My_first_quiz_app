import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'AppRoutes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'English Grammar Quiz',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xffF6F4FF),
      ),

      getPages: AppRoutes.routes,
      initialRoute: AppRoutes.QUIZSCREEN,
    );
  }
}