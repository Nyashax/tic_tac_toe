//score_header.dart
import 'package:flutter/material.dart';

class ScoreHeader extends StatelessWidget { //displaying player and AI scores
  final String playerName;
  final IconData playerIcon;
  final int playerScore;
  final String aiName;
  final IconData aiIcon;
  final int aiScore;
  final int draws;

  const ScoreHeader({ 
    super.key,
    required this.playerName,
    required this.playerIcon,
    required this.playerScore,
    required this.aiName,
    required this.aiIcon,
    required this.aiScore,
    required this.draws,
  });

  @override
  Widget build(BuildContext context) { //score header with player and AI info
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [ // Row for player and AI scores
        _pill(playerIcon, '$playerName  $playerScore'),
        Text('vs', style: Theme.of(context).textTheme.titleMedium),
        _pill(aiIcon, '$aiName  $aiScore'),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), 
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(width: 1),
          ),
          child: Text('Draws $draws'),
        ),
      ]),
    );
  }

  Widget _pill(IconData icon, String label) { //pill shaped container for player and AI info
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(width: 1),
      ),
      child: Row(children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(label)]),
    );
  }
}
