//ai.dart
//AI logic for Tic Tac Toe game
//Provides three difficulty levels: easy, medium, hard
//Easy: random moves
//Medium: mix of random and strategic moves
//Hard: optimal moves using strategy
import 'dart:math';
import '../models/types.dart';
import 'game_logic.dart';

class AIPlayer {
  final Random _rng = Random();
  int mediumTurnCounter = 0; // counts turns for medium difficulty

  int easyMove(GameLogic g) {
    final empties = [for (int i = 0; i < 9; i++) if (g.board[i] == Cell.empty) i];
    return empties[_rng.nextInt(empties.length)]; 
  } // random empty cell

  int hardMove(GameLogic g, Player ai) { // ai is Player.X or Player.O
    final m1 = _completeOrBlock(g, ai); if (m1 != -1) return m1; // win or block
    final m2 = _createFork(g, ai); if (m2 != -1) return m2; // create fork
    if (g.board[4] == Cell.empty) return 4; // take center
    final m4 = _oppositeCorner(g, ai); if (m4 != -1) return m4; // opposite corner
    // take any corner
    final corners = [0,2,6,8].where((i) => g.board[i] == Cell.empty).toList();
    if (corners.isNotEmpty) return corners[_rng.nextInt(corners.length)]; 
    return easyMove(g);
  } // fallback to random

  int mediumMove(GameLogic g, Player ai) { 
    if (mediumTurnCounter == 0) { // first move
      mediumTurnCounter++; 
      return easyMove(g);  // make first move random
    }
    mediumTurnCounter++;
    return (mediumTurnCounter % 2 == 1) ? hardMove(g, ai) : easyMove(g); 
  }

  int _completeOrBlock(GameLogic g, Player ai) { // try to win or block opponent
    final self = ai == Player.X ? Cell.X : Cell.O; // Ai cell type
    final opp  = ai == Player.X ? Cell.O : Cell.X; // players cell type

    int check(Cell target) { // check for 2 in a row 
      for (final line in const [ // all win lines
        [0,1,2],[3,4,5],[6,7,8],
        [0,3,6],[1,4,7],[2,5,8],
        [0,4,8],[2,4,6],
      ]) {
        final a = g.board[line[0]], b = g.board[line[1]], c = g.board[line[2]]; // cells in line
        final cells = [a,b,c]; // list of cells
        final countT = cells.where((x) => x == target).length; 
        final countE = cells.where((x) => x == Cell.empty).length;
        if (countT == 2 && countE == 1) { 
          return line.firstWhere((i) => g.board[i] == Cell.empty);
        }
      }
      return -1;
    }

    final winIdx = check(self); if (winIdx != -1) return winIdx; //
    final blockIdx = check(opp); if (blockIdx != -1) return blockIdx;
    return -1;
  }

  int _createFork(GameLogic g, Player ai) {
    final self = ai == Player.X ? Cell.X : Cell.O;
    List<int> empties = [for (int i = 0; i < 9; i++) if (g.board[i] == Cell.empty) i];

    int twoInARowCountIfPlaced(int idx) {
      final prev = g.board[idx];
      g.board[idx] = self;
      int count = 0;
      for (final line in const [ //all win lines
        [0,1,2],[3,4,5],[6,7,8],
        [0,3,6],[1,4,7],[2,5,8],
        [0,4,8],[2,4,6],
      ]) {
        final a = g.board[line[0]], b = g.board[line[1]], c = g.board[line[2]];
        final cells = [a,b,c];
        if (cells.where((x) => x == self).length == 2 &&
            cells.where((x) => x == Cell.empty).length == 1) {
          count++;
        }
      }
      g.board[idx] = prev;
      return count;
    }

    for (final i in empties) { //check all empty cells
      if (twoInARowCountIfPlaced(i) >= 2) return i;
    }
    return -1;
  }

  int _oppositeCorner(GameLogic g, Player ai) { // if opponent is in the corner take take opposite corner
    const pairs = [(0,8),(2,6)];
    for (final (a,b) in pairs) {
      if (g.board[a] != Cell.empty && g.board[b] == Cell.empty) return b;
      if (g.board[b] != Cell.empty && g.board[a] == Cell.empty) return a;
    }
    return -1;
  }
}
