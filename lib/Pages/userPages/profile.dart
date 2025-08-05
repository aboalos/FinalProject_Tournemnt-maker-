import 'package:flutter/material.dart';

class UserStats {
  final int wins;
  final int losses;
  final int kills;
  final int deaths;
  final int assists;

  UserStats({
    required this.wins,
    required this.losses,
    required this.kills,
    required this.deaths,
    required this.assists,
  });

  double get kda => deaths > 0 ? (kills + assists) / deaths : kills + assists.toDouble();
}

class MatchResult {
  final String tournament;
  final String game;
  final String date; // e.g. "07.03.2023"
  final int scoreA;
  final int scoreB;
  final bool isVictory;

  MatchResult({
    required this.tournament,
    required this.game,
    required this.date,
    required this.scoreA,
    required this.scoreB,
    required this.isVictory,
  });
}

class ProfilePage extends StatefulWidget {
  final String username;
  final String avatarUrl;
  final UserStats stats;
  final MatchResult? liveMatch;
  final List<MatchResult> recentMatches;

  const ProfilePage({
    super.key,
    required this.username,
    required this.avatarUrl,
    required this.stats,
    this.liveMatch,
    required this.recentMatches,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final tabs = ['Info', 'Team', 'Matches', 'Stats'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  Widget buildHeader() {
    return Column(
      children: [
        const SizedBox(height: 24),
        CircleAvatar(
          radius: 48,
          backgroundImage: NetworkImage(widget.avatarUrl),
        ),
        const SizedBox(height: 12),
        Text(widget.username,
            style: const TextStyle(fontSize: 22, color: Colors.white)),
        const SizedBox(height: 4),
        Text('Player', style: TextStyle(color: Colors.white70)),
      ],
    );
  }

  Widget buildMatchesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (widget.liveMatch != null) ...[
          Text('En live', style: TextStyle(color: Colors.purpleAccent)),
          const SizedBox(height: 8),
          _buildMatchCard(widget.liveMatch!, isLive: true),
          const SizedBox(height: 24),
        ],
        Text('recent matches', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 8),
        ...widget.recentMatches.map((m) => _buildMatchCard(m)).toList(),
      ],
    );
  }

  Widget _buildMatchCard(MatchResult m, {bool isLive = false}) {
    return Card(
      color: const Color(0xFF1F2230),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Column(
          children: [
            Icon(Icons.shield, color: Colors.white),
            const SizedBox(height: 4),
            Text(m.tournament, style: TextStyle(fontSize: 10, color: Colors.white70)),
          ],
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${m.scoreA}', style: TextStyle(color: Colors.white, fontSize: 20)),
            const SizedBox(width: 8),
            Text('vs', style: TextStyle(color: Colors.white70)),
            const SizedBox(width: 8),
            Text('${m.scoreB}', style: TextStyle(color: Colors.white, fontSize: 20)),
          ],
        ),
        subtitle: Text(m.date, style: TextStyle(color: Colors.white60)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          decoration: BoxDecoration(
            color: isLive
                ? Colors.blue
                : (m.isVictory ? Colors.green : Colors.red),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            isLive ? 'En live' : (m.isVictory ? 'Victoire' : 'Défaite'),
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ),
    );
  }

  Widget buildStatsTab() {
    final s = widget.stats;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Overall Record', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text('${s.wins}W - ${s.losses}L',
              style: TextStyle(fontSize: 24, color: Colors.white)),
          const SizedBox(height: 24),
          Text('KDA: ${s.kda.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 24, color: Colors.white)),
          const SizedBox(height: 24),
          // you can add more metrics here...
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E1320),
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: const Color(0xFF0E1320),
      ),
      body: Column(
        children: [
          buildHeader(),
          TabBar(
            controller: _tabController,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            tabs: tabs.map((t) => Tab(text: t)).toList(),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Info Tab
                Center(
                  child: Text(
                    'User information goes here…',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
                // Team Tab
                Center(
                  child: Text(
                    'Team info goes here…',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
                // Matches Tab
                buildMatchesTab(),
                // Stats Tab
                buildStatsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
