import 'package:flutter/material.dart';

class XoProvider extends ChangeNotifier {
  List<String> displayText = List.filled(9, '');

  bool _isXTurn = true;
  int _count = 0;
  int _player1Score = 0;
  int _player2Score = 0;

  bool get isXTurn => _isXTurn;
  int get count => _count;
  int get player1Score => _player1Score;
  int get player2Score => _player2Score;

  // Winning combinations (indices)
  final List<List<int>> _winningCombinations = [
    [0, 1, 2], // Row 1
    [3, 4, 5], // Row 2
    [6, 7, 8], // Row 3
    [0, 3, 6], // Column 1
    [1, 4, 7], // Column 2
    [2, 5, 8], // Column 3
    [0, 4, 8], // Diagonal 1
    [2, 4, 6], // Diagonal 2
  ];

  void changeDisplayText(int index, {BuildContext? context}) {
    if (displayText[index].isEmpty) {
      displayText[index] = _isXTurn ? 'X' : 'O';
      _isXTurn = !_isXTurn;
      _count++;

      if (!checkWin(context: context)) {
        if (_count == 9) {
          _showWinDialog('Draw', context: context);
        }
      }

      notifyListeners();
    }
  }

  bool checkWin({BuildContext? context}) {
    for (var combo in _winningCombinations) {
      if (displayText[combo[0]] == displayText[combo[1]] &&
          displayText[combo[0]] == displayText[combo[2]] &&
          displayText[combo[0]].isNotEmpty) {
        if (displayText[combo[0]] == 'X') {
          _player1Score++;
        } else if (displayText[combo[0]] == 'O') {
          _player2Score++;
        }
        _showWinDialog('Winner is ${displayText[combo[0]]}', context: context);
        return true;
      }
    }
    return false;
  }

  void _showWinDialog(String message, {BuildContext? context}) {
    if (context != null) {
      showDialog(
        barrierDismissible: false,
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Colors.black38,
          title: Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontFamily: 'Orbitron',
              color: Colors.pinkAccent,
              shadows: [
                Shadow(blurRadius: 10, color: Colors.pinkAccent),
              ],
            ),
          ),
          content: Icon(
            message.contains('X') ? Icons.close : Icons.circle_outlined,
            size: 50,
            color:
                message.contains('X') ? Colors.blueAccent : Colors.pinkAccent,
          ),
          actions: [
            TextButton(
              onPressed: () {
                resetGame();
                Navigator.of(ctx).pop();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Play Again!'),
            ),
          ],
        ),
      );
    }
  }

  void resetGame() {
    displayText = List.filled(9, '');
    _isXTurn = true;
    _count = 0;
    notifyListeners();
  }

  void resetScore() {
    _player1Score = 0;
    _player2Score = 0;
    notifyListeners();
  }
}
