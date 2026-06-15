import 'package:get/get.dart';
import 'QuizScreen.dart';
import 'result_screen.dart';

class AppRoutes {
  static const String QUIZSCREEN = "/quizscreen";
  static const String RESULTSCREEN = "/resultscreen";

  static List<GetPage> routes = [
    GetPage(
      name: QUIZSCREEN,
      page: () => const QuizScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: RESULTSCREEN,
      page: () => const ResultScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 100),
    ),
  ];
}