import 'package:flutter/material.dart';

class LetterKeyboard extends StatelessWidget {
  final Function(String) onLetterSelected;

  const LetterKeyboard({super.key, required this.onLetterSelected});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 6,
      runSpacing: 6,
      children: List.generate(26, (i) {
        String letter = String.fromCharCode(65 + i);
        return ElevatedButton(
          onPressed: () => onLetterSelected(letter),
          child: Text(letter),
        );
      }),
    );
  }
}
