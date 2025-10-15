import 'package:flutter_test/flutter_test.dart';
import 'package:tic_tac_toe/logic/game_logic.dart';
import 'package:tic_tac_toe/logic/ai.dart';
import 'package:tic_tac_toe/models/types.dart';

void main() {
  test('Hard tries to win if available', () {
    final g = GameLogic(vsAI: false);
    final ai = AIPlayer();
    // O to move, O can win at 2: X X _ / _ O _ / _ _ O is not correct; set board for O win:
    // X X _ / _ O _ / _ _ O  -> O wins at 2 (top-right)
    g.board
      ..setAll(0, [Cell.X, Cell.X, Cell.empty])
      ..setAll(3, [Cell.empty, Cell.O, Cell.empty])
      ..setAll(6, [Cell.empty, Cell.empty, Cell.O]);
    expect(ai.hardMove(g, Player.O), 2);
  });
}
