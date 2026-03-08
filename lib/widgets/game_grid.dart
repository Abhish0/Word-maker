import 'package:flutter/material.dart';
class GameGrid extends StatelessWidget {
  final List<List<String>> grid;
  final int? selectedRow;
  final int? selectedCol;
  final void Function(int row, int col) onCellTap;
  final Set<List<int>> tempHighlights;

  const GameGrid({
    super.key,
    required this.grid,
    required this.selectedRow,
    required this.selectedCol,
    required this.onCellTap,
    required this.tempHighlights,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: grid.length,
        ),
        itemCount: grid.length * grid.length,
        itemBuilder: (context, index) {
          int row = index ~/ grid.length;
          int col = index % grid.length;
          String letter = grid[row][col];

          bool isHighlighted = tempHighlights.any((pos) => pos[0] == row && pos[1] == col);

          return GestureDetector(
            onTap: () => onCellTap(row, col),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                color: selectedRow == row && selectedCol == col
                    ? Colors.yellow.withOpacity(0.4)
                    : isHighlighted
                        ? Colors.greenAccent.withOpacity(0.5)
                        : Colors.white,
                border: Border.all(color: Colors.black12),
              ),
              child: Center(
                child: Text(
                  letter,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
