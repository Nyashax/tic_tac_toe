// board_grid.dart
import 'package:flutter/material.dart';
import '../models/types.dart';

class BoardGrid extends StatelessWidget { 
  final List<Cell> board;
  final void Function(int index) onTap;
  const BoardGrid({super.key, required this.board, required this.onTap});

  @override
  Widget build(BuildContext context) { // 3x3 grid for the game board
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(), //disable scrolling
        itemCount: 9,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3), //3 columns
        itemBuilder: (context, i) {
          final cell = board[i];
          return InkWell(
            onTap: () => onTap(i), 
            child: Container(
              decoration: BoxDecoration(border: Border.all(width: 1)), 
              child: Center(
                child: Text(
                  cell.symbol,
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
