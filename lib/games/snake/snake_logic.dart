import 'dart:math';

/// Direction the snake is moving
enum Direction { up, down, left, right }

/// Snake game logic with tick-based movement
class SnakeLogic {
  static const int gridSize = 20;

  List<Point<int>> snake = [];
  Point<int> food = const Point(10, 10);
  Direction direction = Direction.right;
  Direction _nextDirection = Direction.right;
  bool gameOver = false;
  int score = 0;
  final _random = Random();

  SnakeLogic() {
    reset();
  }

  /// Reset the game to initial state
  void reset() {
    snake = [
      const Point(5, 10),
      const Point(4, 10),
      const Point(3, 10),
    ];
    direction = Direction.right;
    _nextDirection = Direction.right;
    gameOver = false;
    score = 0;
    _spawnFood();
  }

  /// Set the next direction (prevents 180-degree turns)
  void setDirection(Direction newDir) {
    if (gameOver) return;

    // Prevent reversing direction
    if (direction == Direction.up && newDir == Direction.down) return;
    if (direction == Direction.down && newDir == Direction.up) return;
    if (direction == Direction.left && newDir == Direction.right) return;
    if (direction == Direction.right && newDir == Direction.left) return;

    _nextDirection = newDir;
  }

  /// Advance one game tick
  void tick() {
    if (gameOver) return;

    direction = _nextDirection;

    // Calculate new head position
    final head = snake.first;
    Point<int> newHead;

    switch (direction) {
      case Direction.up:
        newHead = Point(head.x, head.y - 1);
        break;
      case Direction.down:
        newHead = Point(head.x, head.y + 1);
        break;
      case Direction.left:
        newHead = Point(head.x - 1, head.y);
        break;
      case Direction.right:
        newHead = Point(head.x + 1, head.y);
        break;
    }

    // Check wall collision
    if (newHead.x < 0 ||
        newHead.x >= gridSize ||
        newHead.y < 0 ||
        newHead.y >= gridSize) {
      gameOver = true;
      return;
    }

    // Check self collision
    if (snake.contains(newHead)) {
      gameOver = true;
      return;
    }

    // Move snake
    snake.insert(0, newHead);

    // Check food collision
    if (newHead == food) {
      score += 10;
      _spawnFood();
    } else {
      snake.removeLast();
    }
  }

  /// Spawn food at random empty position
  void _spawnFood() {
    Point<int> newFood;
    do {
      newFood = Point(
        _random.nextInt(gridSize),
        _random.nextInt(gridSize),
      );
    } while (snake.contains(newFood));
    food = newFood;
  }
}
