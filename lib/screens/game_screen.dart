// game_screen.dart
// Game screen for Tic Tac Toe
// Manages game state, user interactions, AI moves, and score tracking
import 'package:flutter/material.dart';
import '../logic/game_logic.dart';
import '../logic/ai.dart';
import '../models/types.dart';
import '../storage/prefs.dart';
import '../widgets/board_grid.dart';
import '../widgets/score_header.dart';
import '../app_router.dart';
import 'level_screen.dart';

class GameScreen extends StatefulWidget {  
  final GameArgs args; 
  const GameScreen({super.key, required this.args}); //receive difficulty level
  @override
  State<GameScreen> createState() => _GameScreenState(); // stateful to manage game state
}

class _GameScreenState extends State<GameScreen> { 
  late GameLogic game; 
  final ai = AIPlayer(); // AI player instance
  final repo = ScoreRepo(); // score repository
  int wins = 0, losses = 0, draws = 0; // score counters

  @override
  void initState() { 
    super.initState(); 
    game = GameLogic(vsAI: true, start: Player.X); // player always starts first
    _loadScores(); // load scores from storage
  }

  Future<void> _loadScores() async { // load scores from storage
    final (w, l, d) = await repo.load();
    if (!mounted) return; //checking if widget is still mounted
    setState(() {
      wins = w; 
      losses = l;
      draws = d;
    });  //updating scores
  }

  Future<void> _saveScores() async { // save scores to storage
    await repo.save(wins: wins, losses: losses, draws: draws); 
  }

  Future<void> _onTap(int index) async { //handling players move
    if (!game.isValidMove(index)) return;
    setState(() {
      game.place(index);
    });
    final result = _checkEnd(); //checking if the game is finished
    if (result != null) return;

    // AI move
    final aiIndex = switch (widget.args.difficulty) { // selecting ai move based on difficulty
      Difficulty.easy => ai.easyMove(game),
      Difficulty.medium => ai.mediumMove(game, Player.O),
      Difficulty.hard => ai.hardMove(game, Player.O),
    };
    setState(() {
      game.place(aiIndex);
    });
    _checkEnd();
  }

  Player? _checkEnd() { // check for win/draw after each move
    final w = game.winner();
    if (w != null) {
      final youWin = w == Player.X;
      setState(() { 
        if (youWin) { 
          wins++;
        } else {
          losses++;
        }
      });
      _saveScores(); // save updated scores
      _showResultDialog(youWin ? 'You win!' : 'AI wins'); 
      return w;
    }
    if (game.isDraw()) {
      setState(() {
        draws++;
      });
      _saveScores();
      _showResultDialog('Draw');
      return Player.X; // dummy non-null
    }
    return null;
  }

  void _showResultDialog(String msg) {  
    showDialog(
      context: context, //showinfg dialog at end of game
      builder: (_) {
        return AlertDialog(
          title: Text(msg),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() => game.reset());
              },
              child: const Text('Play again'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Back'),
            ),
          ],
        );
      },
    );
  }

  String _turnLabel() => // display current turn
      '${game.currentTurn == Player.X ? 'X' : 'O'} turn'; // player is always X

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(
              context,
              AppRouter.settings,
              arguments: AppRouter.game,
            ),
            icon: const Icon(Icons.settings),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Scoreboard
            ScoreHeader(
              playerName: 'Player',
              playerIcon: Icons.circle,
              playerScore: wins,
              aiName: 'AI',
              aiIcon: Icons.smart_toy,
              aiScore: losses,
              draws: draws,
            ),

            // Board (fixed size, centered)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: SizedBox(
                  width: 300,   // i need to make widget biggwr!
                  height: 300,  
                  child: BoardGrid(board: game.board, onTap: _onTap),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Undo and turn indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton.small(
                  onPressed: () {
                    setState(() => game.undo());
                  },
                  child: const Icon(Icons.undo),
                ),
                const SizedBox(width: 16),
                Text(
                  _turnLabel(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
