import 'package:flutter/material.dart';

class BracketScreen extends StatelessWidget {
  const BracketScreen({super.key});

  Widget matchCard({
    required String team1,
    required int score1,
    required String team2,
    required int score2,
    bool isLive = false,
    bool isMatchFinished = false,
  }) {
    Color getScoreColor(int score1, int score2, bool isFirstTeam) {
      if (score1 == score2) return Colors.white;
      return (isFirstTeam && score1 > score2) || (!isFirstTeam && score2 > score1)
          ? Colors.green
          : Colors.white.withOpacity(0.6);
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2632),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        children: [
          if (isLive)
            Container(
              alignment: Alignment.centerRight,
              margin: const EdgeInsets.only(bottom: 6),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.purpleAccent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'En live',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          teamRow(team1, score1, getScoreColor(score1, score2, true)),
          const SizedBox(height: 6),
          teamRow(team2, score2, getScoreColor(score1, score2, false)),
        ],
      ),
    );
  }

  Widget teamRow(String teamName, int score, Color scoreColor) {
    return Row(
      children: [
        const Icon(Icons.shield, size: 18, color: Colors.white), // placeholder for logo
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            teamName,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
        Text(
          score.toString(),
          style: TextStyle(color: scoreColor, fontSize: 16, fontWeight: FontWeight.bold),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E1320),
      appBar: AppBar(
        title: const Text("Bracket"),
        backgroundColor: const Color(0xFF0E1320),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            matchCard(team1: 'Fnatic', score1: 2, team2: 'G2 Esport', score2: 0),
            matchCard(team1: 'Fnatic', score1: 1, team2: 'G2 Esport', score2: 1, isLive: true),
            matchCard(team1: 'Fnatic', score1: 1, team2: 'G2 Esport', score2: 1, isLive: true),
            matchCard(team1: 'Fnatic', score1: 2, team2: 'G2 Esport', score2: 0),
          ],
        ),
      ),
    );
  }
}
