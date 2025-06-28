import 'package:flutter/material.dart';

class PlayerScorePanel extends StatelessWidget {
  final String name;
  final int score;
  final bool isCurrent;

  const PlayerScorePanel({super.key, 
    required this.name,
    required this.score,
    required this.isCurrent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      padding: EdgeInsets.all(8),
      color: isCurrent ? Colors.blue[100] : Colors.grey[200],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(name, textAlign: TextAlign.center),
          SizedBox(height: 8),
          Text(
            "$score",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isCurrent ? Colors.blue : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
