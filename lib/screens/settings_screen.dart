// settings_screen.dart
// Settings screen to view/reset scores and navigate back
import 'package:flutter/material.dart';
import '../app_router.dart';
import '../storage/prefs.dart';

class SettingsScreen extends StatefulWidget { 
  final String? backToRoute;
  const SettingsScreen({super.key, this.backToRoute}); 

  @override
  State<SettingsScreen> createState() => _SettingsScreenState(); 
}

class _SettingsScreenState extends State<SettingsScreen> {
  final repo = ScoreRepo();
  int wins = 0, losses = 0, draws = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final (w, l, d) = await repo.load(); //loading scores from storage
    if (!mounted) return;
    setState(() { wins = w; losses = l; draws = d; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Wins: $wins   Losses: $losses   Draws: $draws'), //displays the score
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () async { await repo.reset(); await _load(); }, //rest the scores
            icon: const Icon(Icons.refresh),
            label: const Text('Reset Scoreboard'),
          ),
          const SizedBox(height: 24),
          Wrap(spacing: 12, children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRouter.home, (r) => false), 
              child: const Text('Back to Home'),
            ),
            ElevatedButton(
              onPressed: () {
                final route = widget.backToRoute ?? AppRouter.home;   //goes to home page
                Navigator.pushNamedAndRemoveUntil(context, route, (r) => false); 
              },
              child: const Text('Back to Game'),
            ),
          ]),
        ]),
      ),
    );
  }
}
