import 'package:flutter/material.dart';

class WordHistoryPanel extends StatelessWidget {
  final List<Map<String, dynamic>> scoredWords;

  const WordHistoryPanel({super.key, required this.scoredWords});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("📝 Words Formed", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: scoredWords.length,
              itemBuilder: (context, index) {
                final wordEntry = scoredWords[index];
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(
                    color: wordEntry['color'].withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: wordEntry['color']),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        wordEntry['word'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("P${wordEntry['player']}", style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
