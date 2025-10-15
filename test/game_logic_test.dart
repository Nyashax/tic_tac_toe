import 'package:flutter_test/flutter_test.dart';
import 'package:tic_tac_toe/logic/game_logic.dart';
import 'package:tic_tac_toe/models/types.dart';

void main() {
  test('vM1 isValidMove() true on empty', () {
    final g = GameLogic(vsAI: false);
    expect(g.isValidMove(0), true);
  });

  test('Win detection row', () {
    final g = GameLogic(vsAI: false);
    g.place(0); // X
    g.place(3); // O
    g.place(1); // X
    g.place(4); // O
    g.place(2); // X -> win
    expect(g.winner(), Player.X);
  });

  test('Undo removes last two moves in PvAI', () {
    final g = GameLogic(vsAI: true);
    g.place(0); // X
    g.place(4); // O (simulate AI)
    g.undo();
    // both cleared, X turn again
    expect(g.board[0], Cell.empty);
    expect(g.board[4], Cell.empty);
    expect(g.currentTurn, Player.X);
  });

  test('Draw detection', () {
    final g = GameLogic(vsAI: false);
    // X O X / X X O / O X O  (no winner)
    for (final i in [0,1,2,3,5,4,6,7,8]) { g.place(i); }
    expect(g.isDraw(), true);
  });
}
