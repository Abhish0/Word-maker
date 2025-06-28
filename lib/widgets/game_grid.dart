import 'package:flutter/material.dart';

class GameGrid extends StatelessWidget {
  final List<List<String>> grid;
  final int? selectedRow;
  final int? selectedCol;
  final void Function(int row, int col) onCellTap;
  final Map<String, Map<String, dynamic>> detectedWords;

  const GameGrid({
    super.key,
    required this.grid,
    required this.selectedRow,
    required this.selectedCol,
    required this.onCellTap,
    required this.detectedWords,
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

          // Find which words this cell is part of
          List<Color> highlightColors = [];
          detectedWords.forEach((word, data) {
            for (List pos in data['positions']) {
              if (pos[0] == row && pos[1] == col) {
                highlightColors.add(data['color']);
                break;
              }
            }
          });

          return GestureDetector(
            onTap: () => onCellTap(row, col),
            child: Container(
              margin: EdgeInsets.all(1),
              decoration: BoxDecoration(
                color: selectedRow == row && selectedCol == col
                    ? Colors.yellow.withOpacity(0.3)
                    : Colors.white,
                border: Border.all(color: Colors.black12),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    letter,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  if (highlightColors.isNotEmpty)
                    Positioned(
                      bottom: 2,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: highlightColors.map((color) {
                          return Container(
                            width: 6,
                            height: 6,
                            margin: EdgeInsets.symmetric(horizontal: 1),
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
