//prefs.dart
// Manages persistent storage of game scores using SharedPreferences
import 'package:shared_preferences/shared_preferences.dart';

class ScoreRepo { // repository for storing and retrieving scores
  static const _kWins = 'wins';
  static const _kLosses = 'losses';
  static const _kDraws = 'draws';

  Future<(int wins, int losses, int draws)> load() async {  // loading scores from storage
    final p = await SharedPreferences.getInstance(); 
    return (p.getInt(_kWins) ?? 0, p.getInt(_kLosses) ?? 0, p.getInt(_kDraws) ?? 0);
    }

  Future<void> save({required int wins, required int losses, required int draws}) async { // saving scores to storage
    final p = await SharedPreferences.getInstance();
    await p.setInt(_kWins, wins);
    await p.setInt(_kLosses, losses);
    await p.setInt(_kDraws, draws);
  }

  Future<void> reset() async => save(wins: 0, losses: 0, draws: 0); //resting the score board
}
