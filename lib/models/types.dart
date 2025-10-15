// types.dart
// Defines the core types and enums for Tic Tac Toe game
enum Player { X, O }
enum Cell { empty, X, O }

extension CellExt on Cell {
  String get symbol => switch (this) { Cell.X => 'X', Cell.O => 'O', _ => '' }; // X, O, or empty string
}
