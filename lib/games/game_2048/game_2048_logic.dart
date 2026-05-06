import 'dart:math';

/// 2048 game logic with tile merging
class Game2048Logic {
  static const int gridSize = 4;

  List<List<int>> grid = List.generate(gridSize, (_) => List.filled(gridSize, 0));
  int score = 0;
  bool gameOver = false;
  bool won = false;
  final _random = Random();

  Game2048Logic() {
    reset();
  }

  /// Reset to fresh game
  void reset() {
    grid = List.generate(gridSize, (_) => List.filled(gridSize, 0));
    score = 0;
    gameOver = false;
    won = false;
    _addRandomTile();
    _addRandomTile();
  }

  /// Swipe in a direction, returns true if board changed
  bool swipe(Direction2048 direction) {
    if (gameOver) return false;

    final oldGrid = grid.map((row) => List<int>.from(row)).toList();

    switch (direction) {
      case Direction2048.left:
        _moveLeft();
        break;
      case Direction2048.right:
        _moveRight();
        break;
      case Direction2048.up:
        _moveUp();
        break;
      case Direction2048.down:
        _moveDown();
        break;
    }

    // Check if board changed
    bool changed = false;
    for (int r = 0; r < gridSize; r++) {
      for (int c = 0; c < gridSize; c++) {
        if (grid[r][c] != oldGrid[r][c]) {
          changed = true;
          break;
        }
      }
      if (changed) break;
    }

    if (changed) {
      _addRandomTile();
      _checkGameOver();
    }

    return changed;
  }

  void _moveLeft() {
    for (int r = 0; r < gridSize; r++) {
      grid[r] = _mergeLine(grid[r]);
    }
  }

  void _moveRight() {
    for (int r = 0; r < gridSize; r++) {
      grid[r] = _mergeLine(grid[r].reversed.toList()).reversed.toList();
    }
  }

  void _moveUp() {
    for (int c = 0; c < gridSize; c++) {
      final col = [for (int r = 0; r < gridSize; r++) grid[r][c]];
      final merged = _mergeLine(col);
      for (int r = 0; r < gridSize; r++) {
        grid[r][c] = merged[r];
      }
    }
  }

  void _moveDown() {
    for (int c = 0; c < gridSize; c++) {
      final col = [for (int r = 0; r < gridSize; r++) grid[r][c]];
      final merged = _mergeLine(col.reversed.toList()).reversed.toList();
      for (int r = 0; r < gridSize; r++) {
        grid[r][c] = merged[r];
      }
    }
  }

  /// Merge tiles in a line (left direction)
  List<int> _mergeLine(List<int> line) {
    // Remove zeros
    final nonZero = line.where((v) => v != 0).toList();
    final result = <int>[];

    int i = 0;
    while (i < nonZero.length) {
      if (i + 1 < nonZero.length && nonZero[i] == nonZero[i + 1]) {
        final merged = nonZero[i] * 2;
        result.add(merged);
        score += merged;
        if (merged == 2048) won = true;
        i += 2;
      } else {
        result.add(nonZero[i]);
        i++;
      }
    }

    // Pad with zeros
    while (result.length < gridSize) {
      result.add(0);
    }

    return result;
  }

  /// Add a random tile (90% chance of 2, 10% chance of 4)
  void _addRandomTile() {
    final empty = <Point<int>>[];
    for (int r = 0; r < gridSize; r++) {
      for (int c = 0; c < gridSize; c++) {
        if (grid[r][c] == 0) empty.add(Point(r, c));
      }
    }

    if (empty.isEmpty) return;

    final pos = empty[_random.nextInt(empty.length)];
    grid[pos.x][pos.y] = _random.nextDouble() < 0.9 ? 2 : 4;
  }

  /// Check if no more moves are possible
  void _checkGameOver() {
    // Check for empty cells
    for (int r = 0; r < gridSize; r++) {
      for (int c = 0; c < gridSize; c++) {
        if (grid[r][c] == 0) return;
      }
    }

    // Check for possible merges
    for (int r = 0; r < gridSize; r++) {
      for (int c = 0; c < gridSize; c++) {
        if (c + 1 < gridSize && grid[r][c] == grid[r][c + 1]) return;
        if (r + 1 < gridSize && grid[r][c] == grid[r + 1][c]) return;
      }
    }

    gameOver = true;
  }
}

enum Direction2048 { up, down, left, right }
