import 'package:get/get.dart';
import 'QuizScreen.dart';
import 'result_screen.dart';
import 'login_screen.dart';
import 'leaderboard_screen.dart';

class AppRoutes {
  static const LOGIN = "/login";
  static const QUIZ = "/quiz";
  static const RESULT = "/result";
  static const String LEADERBOARD = "/leaderboard";

  static List<GetPage> routes = [
    GetPage(
      name: LOGIN,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: QUIZ,
      page: () => const QuizScreen(),
    ),
    GetPage(
      name: RESULT,
      page: () => const ResultScreen(),
    ),
    GetPage(
      name: LEADERBOARD,
      page: () => const LeaderboardScreen(),
    ),
  ];
}