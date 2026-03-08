import 'package:flutter/material.dart';

class LetterKeyboard extends StatelessWidget {
  final void Function(String) onLetterSelected;

  const LetterKeyboard({super.key, required this.onLetterSelected});

  static const List<String> row1 = ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'];
  static const List<String> row2 = ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'];
  static const List<String> row3 = ['Z', 'X', 'C', 'V', 'B', 'N', 'M'];

  Widget _buildRow(List<String> letters, {double sidePadding = 0}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: sidePadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: letters
            .map(
              (letter) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(2.5),
                  child: ElevatedButton(
                    onPressed: () => onLetterSelected(letter),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      letter,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow(row1),
        _buildRow(row2, sidePadding: 16),
        _buildRow(row3, sidePadding: 32),
      ],
    );
  }
}
