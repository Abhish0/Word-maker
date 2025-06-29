import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/game_grid.dart';
import '../widgets/letter_keyboard.dart';
import '../widgets/player_score_panel.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int gridSize = 10;

  List<List<String>> grid =
      List.generate(gridSize, (_) => List.generate(gridSize, (_) => ''));

  int currentPlayer = 1;
  int player1Score = 0;
  int player2Score = 0;

  int? selectedRow;
  int? selectedCol;

  Set<String> validWords = {};
  bool isWordsLoaded = false;

  final Map<String, Map<String, dynamic>> detectedWords = {};
  final Set<String> scoredWords = {};

  @override
  void initState() {
    super.initState();
    loadWords();
  }

  Future<void> loadWords() async {
    final raw = await rootBundle.loadString('assets/words.txt');
    final lines = raw.split('\n');
    setState(() {
      validWords = lines
          .map((word) => word.trim().toUpperCase())
          .where((w) => w.length >= 3)
          .toSet();
      isWordsLoaded = true;
    });
  }

  void _onCellTap(int row, int col) {
    setState(() {
      selectedRow = row;
      selectedCol = col;
    });
  }

  void _onLetterSelected(String letter) {
    if (selectedRow != null && selectedCol != null) {
      final row = selectedRow!;
      final col = selectedCol!;
      if (grid[row][col].isEmpty) {
        setState(() {
          grid[row][col] = letter;
          _checkForWordAndScore(row, col);
          currentPlayer = (currentPlayer == 1) ? 2 : 1;
          selectedRow = null;
          selectedCol = null;
        });
      }
    }
  }

  Color _getRandomSoftColor() {
    final hue = Random().nextDouble() * 360;
    return HSVColor.fromAHSV(1, hue, 0.5, 0.85).toColor();
  }

  void _checkForWordAndScore(int row, int col) {
    void checkLineForWords(List<String> sequence, int placedIndex, bool isHorizontal) {
      for (int start = 0; start <= placedIndex; start++) {
        for (int end = placedIndex + 1; end <= sequence.length; end++) {
          final word = sequence.sublist(start, end).join();
          if (word.length >= 3 && validWords.contains(word)) {
            if (scoredWords.contains(word)) continue;
            scoredWords.add(word);
            int points = word.length * 10;
            if (currentPlayer == 1) {
              player1Score += points;
            } else {
              player2Score += points;
            }

            List<List<int>> positions = [];
            for (int i = start; i < end; i++) {
              if (isHorizontal) {
                positions.add([row, col - placedIndex + i]);
              } else {
                positions.add([row - placedIndex + i, col]);
              }
            }

            detectedWords[word] = {
              'positions': positions,
              'color': _getRandomSoftColor(),
            };

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Word "$word" formed! +$points points')),
            );
          }
        }
      }
    }

    // Horizontal segment
    int startCol = col;
    while (startCol > 0 && grid[row][startCol - 1].isNotEmpty) startCol--;
    int endCol = col;
    while (endCol < gridSize - 1 && grid[row][endCol + 1].isNotEmpty) endCol++;
    List<String> horizontalSegment = [];
    for (int c = startCol; c <= endCol; c++) {
      horizontalSegment.add(grid[row][c]);
    }
    checkLineForWords(horizontalSegment, col - startCol, true);

    // Vertical segment
    int startRow = row;
    while (startRow > 0 && grid[startRow - 1][col].isNotEmpty) startRow--;
    int endRow = row;
    while (endRow < gridSize - 1 && grid[endRow + 1][col].isNotEmpty) endRow++;
    List<String> verticalSegment = [];
    for (int r = startRow; r <= endRow; r++) {
      verticalSegment.add(grid[r][col]);
    }
    checkLineForWords(verticalSegment, row - startRow, false);
  }

  @override
  Widget build(BuildContext context) {
    if (!isWordsLoaded) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Player $currentPlayer's Turn"),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              "Place letters to form words. Last player to complete a word gets the points!.",
              style: TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Row(
              children: [
                PlayerScorePanel(
                  name: "Player 1",
                  score: player1Score,
                  isCurrent: currentPlayer == 1,
                ),
                Expanded(
                  child: GameGrid(
                    grid: grid,
                    selectedRow: selectedRow,
                    selectedCol: selectedCol,
                    onCellTap: _onCellTap,
                    detectedWords: detectedWords,
                  ),
                ),
                PlayerScorePanel(
                  name: "Player 2",
                  score: player2Score,
                  isCurrent: currentPlayer == 2,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: LetterKeyboard(onLetterSelected: _onLetterSelected),
          ),
        ],
      ),
    );
  }
}
