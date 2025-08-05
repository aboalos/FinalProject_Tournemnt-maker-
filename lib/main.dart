import 'package:flutter/material.dart';
import 'package:flutter_task/Pages/signPages/home_page.dart';
import 'package:flutter_task/Pages/userPages/profile.dart';
import 'package:flutter_task/Pages/userPages/tournament_brackets_page.dart';
import 'package:flutter_task/Pages/userPages/mainPage.dart';
import 'Pages/signPages/signup_page.dart';
import 'Pages/signPages/login_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Login and Sign Up",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Ralway"),
      initialRoute: '/signup',
      routes: {
        '/': (context) => HomePage(),
        '/login': (context) => LoginPage(),
        '/signup': (context) => SignupPage(),
        '/main': (context) => Mainpage(),
        '/adminDashboard': (context) => BracketPage(),
        '/userProfile': (context) => ProfilePage(
              username: "PlayerOne",
              avatarUrl: "https://i.pinimg.com/736x/0c/28/0e/0c280e73ee28071b505c98b424aed57d.jpg",
              stats: UserStats(
                wins: 12,
                losses: 5,
                kills: 78,
                deaths: 44,
                assists: 90,
              ),
              liveMatch: MatchResult(
                tournament: "1001 Griffes",
                game: "Waven",
                date: "04.04.2023",
                scoreA: 1,
                scoreB: 0,
                isVictory: true,
              ),
              recentMatches: [
                MatchResult(
                  tournament: "Open Winter Cup",
                  game: "Dofus",
                  date: "07.03.2023",
                  scoreA: 2,
                  scoreB: 1,
                  isVictory: true,
                ),
                MatchResult(
                  tournament: "Open Winter Cup",
                  game: "Dofus",
                  date: "06.03.2023",
                  scoreA: 1,
                  scoreB: 2,
                  isVictory: false,
                ),
                MatchResult(
                  tournament: "Open Winter Cup",
                  game: "Dofus",
                  date: "05.03.2023",
                  scoreA: 2,
                  scoreB: 1,
                  isVictory: true,
                ),
              ],
            ),
      },
    );
  }
}
