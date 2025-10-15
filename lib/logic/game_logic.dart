// game_logic.dart
// Core game logic for Tic Tac Toe
// stores the board, current turn, win/draw detection, undo, reset
import '../models/types.dart';

class GameLogic { 
  final List<Cell> board;
  static const List<List<int>> winLines = [
    [0,1,2],[3,4,5],[6,7,8], // rows
    [0,3,6],[1,4,7],[2,5,8], // cols
    [0,4,8],[2,4,6],         // diags
  ]; 

  final List<(int, Cell)> _history = []; 
  bool vsAI; // true if playing against AI
  Player currentTurn; 

  GameLogic({this.vsAI = true, Player start = Player.X})
      : currentTurn = start, // player always starts fist
        board = List<Cell>.filled(9, Cell.empty);

  //Only turns true if a move is legal
  bool isValidMove(int index) => 
      index >= 0 && index < 9 && board[index] == Cell.empty; // check if cell is empty

  bool place(int index) {
    if (!isValidMove(index)) return false;
    final cell = currentTurn == Player.X ? Cell.X : Cell.O; //current playe cell
    board[index] = cell;
    _history.add((index, cell));
    _swapTurn();
    return true;
  } // place a move for current player

  void _swapTurn() =>
      currentTurn = (currentTurn == Player.X) ? Player.O : Player.X; //swap turn

  (Player?, List<int>?) winnerDetailed() { // returns winner and winning line
    for (final line in winLines) {
      final a = board[line[0]], b = board[line[1]], c = board[line[2]];
      if (a != Cell.empty && a == b && b == c) {
        return (a == Cell.X ? Player.X : Player.O, line);
      }
    }
    return (null, null);
  }

  Player? winner() => winnerDetailed().$1; //returning winner if there is any

  bool isDraw() =>
      winner() == null && board.every((c) => c != Cell.empty); //checking for draw

  void undo() { 
    int pops = vsAI ? 2 : 1;
    while (pops > 0 && _history.isNotEmpty) { // pop last move
      final (idx, _) = _history.removeLast();
      board[idx] = Cell.empty;
      _swapTurn(); // swap turn back
      pops--; 
    }
  }

  void reset({Player start = Player.X}) { //reset game
    for (var i = 0; i < 9; i++) board[i] = Cell.empty; //clears the board
    _history.clear(); 
    currentTurn = start; //allway start first
  }
}
