//level_screen.dart
// Level selection screen for Tic Tac Toe
// USers are able to pick difficlulty level for AI opponent: Easy, Medium, Hard
import 'package:flutter/material.dart';
import '../app_router.dart';

enum Difficulty { easy, medium, hard }

class LevelScreen extends StatelessWidget {
  const LevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pick Level')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [ //level buttons
          ElevatedButton(onPressed: () => _start(context, Difficulty.easy), child: const Text('Easy')),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () => _start(context, Difficulty.medium), child: const Text('Medium')),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () => _start(context, Difficulty.hard), child: const Text('Hard')),
          const SizedBox(height: 24),
          OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Back')),
        ]),
      ),
    );
  }

  void _start(BuildContext ctx, Difficulty d) {
    Navigator.pushNamed(ctx, AppRouter.game, arguments: GameArgs(difficulty: d)); //moving to game screen with selected difficulty
  }
}

class GameArgs {
  final Difficulty difficulty;
  GameArgs({required this.difficulty});
}
