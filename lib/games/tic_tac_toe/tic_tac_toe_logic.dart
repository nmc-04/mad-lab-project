import 'dart:math';

/// Tic Tac Toe game logic with simple AI opponent
class TicTacToeLogic {
  // Board: 0=empty, 1=X(player), 2=O(AI)
  List<int> board = List.filled(9, 0);
  bool isPlayerTurn = true;
  bool gameOver = false;
  int? winner; // null=no winner yet, 0=draw, 1=player, 2=AI
  final _random = Random();

  /// Player makes a move at the given index
  bool makeMove(int index) {
    if (board[index] != 0 || gameOver) return false;

    board[index] = 1; // Player is X
    _checkGameState();

    if (!gameOver) {
      _aiMove();
      _checkGameState();
    }

    return true;
  }

  /// AI makes a random valid move
  void _aiMove() {
    final emptySpots = <int>[];
    for (int i = 0; i < 9; i++) {
      if (board[i] == 0) emptySpots.add(i);
    }
    if (emptySpots.isEmpty) return;

    // Try to win first
    for (final spot in emptySpots) {
      board[spot] = 2;
      if (_checkWinner() == 2) return;
      board[spot] = 0;
    }

    // Try to block player
    for (final spot in emptySpots) {
      board[spot] = 1;
      if (_checkWinner() == 1) {
        board[spot] = 2;
        return;
      }
      board[spot] = 0;
    }

    // Take center if available
    if (board[4] == 0) {
      board[4] = 2;
      return;
    }

    // Random move
    final move = emptySpots[_random.nextInt(emptySpots.length)];
    board[move] = 2;
  }

  /// Check if there's a winner or draw
  void _checkGameState() {
    final w = _checkWinner();
    if (w != null) {
      gameOver = true;
      winner = w;
    } else if (!board.contains(0)) {
      gameOver = true;
      winner = 0; // Draw
    }
  }

  /// Returns winner (1 or 2), or null if no winner
  int? _checkWinner() {
    const lines = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Cols
      [0, 4, 8], [2, 4, 6], // Diagonals
    ];

    for (final line in lines) {
      if (board[line[0]] != 0 &&
          board[line[0]] == board[line[1]] &&
          board[line[1]] == board[line[2]]) {
        return board[line[0]];
      }
    }
    return null;
  }

  /// Get the winning line indices (for highlighting)
  List<int>? getWinningLine() {
    const lines = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [1, 4, 7], [2, 5, 8],
      [0, 4, 8], [2, 4, 6],
    ];

    for (final line in lines) {
      if (board[line[0]] != 0 &&
          board[line[0]] == board[line[1]] &&
          board[line[1]] == board[line[2]]) {
        return line;
      }
    }
    return null;
  }

  /// Reset the game
  void reset() {
    board = List.filled(9, 0);
    isPlayerTurn = true;
    gameOver = false;
    winner = null;
  }

  /// Get the score based on result
  int get score {
    if (winner == 1) return 100;
    if (winner == 0) return 50;
    return 0;
  }
}
