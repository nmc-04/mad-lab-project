import 'package:flutter/material.dart';
import 'dart:async';
import '../../services/local_storage_service.dart';
import 'snake_logic.dart';

class SnakeScreen extends StatefulWidget {
  const SnakeScreen({super.key});

  @override
  State<SnakeScreen> createState() => _SnakeScreenState();
}

class _SnakeScreenState extends State<SnakeScreen> {
  final SnakeLogic _logic = SnakeLogic();
  Timer? _gameTimer;
  bool _isPlaying = false;
  bool _gameOver = false;
  bool _coinsAwarded = false;

  void _startGame() {
    setState(() {
      _logic.reset();
      _isPlaying = true;
      _gameOver = false;
      _coinsAwarded = false;
    });

    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(
      Duration(milliseconds: 150), // Hardcoded tickMs
      (_) => _gameLoop(),
    );
  }

  void _gameLoop() {
    if (!mounted) return;

    setState(() {
      _logic.tick();
      if (_logic.gameOver) {
        _endGame();
      }
    });
  }

  void _endGame() {
    _gameTimer?.cancel();
    setState(() {
      _isPlaying = false;
      _gameOver = true;
    });
    _awardCoins();
  }

  Future<void> _awardCoins() async {
    if (_coinsAwarded) return;
    _coinsAwarded = true;

    final coins = _logic.score; // 1 coin per score
    if (coins > 0) {
      final currentCoins = LocalStorageService.getCoins();
      await LocalStorageService.setCoins(currentCoins + coins);
    }

    final currentHighScore = LocalStorageService.getHighScore('snake');
    if (_logic.score > currentHighScore) {
      await LocalStorageService.setHighScore('snake', _logic.score);
    }
    
    await LocalStorageService.incrementGamesPlayed();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Snake'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Score: ${_logic.score}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  'High Score: ${LocalStorageService.getHighScore("snake")}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Game Board
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    border: Border.all(color: Theme.of(context).primaryColor, width: 2),
                  ),
                  child: Stack(
                    children: [
                      CustomPaint(
                        painter: SnakePainter(
                          snake: _logic.snake.map((p) => Offset(p.x.toDouble(), p.y.toDouble())).toList(),
                          food: Offset(_logic.food.x.toDouble(), _logic.food.y.toDouble()),
                          gridSize: SnakeLogic.gridSize,
                          snakeColor: Theme.of(context).primaryColor,
                          foodColor: Colors.red,
                        ),
                        size: Size.infinite,
                      ),
                      if (!_isPlaying)
                        Center(
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (_gameOver) ...[
                                    const Text(
                                      'Game Over!',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Score: ${_logic.score}',
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                    const SizedBox(height: 16),
                                  ],
                                  ElevatedButton.icon(
                                    label: Text(_gameOver ? 'Play Again' : 'Start Game'),
                                    onPressed: _startGame,
                                    icon: Icon(_gameOver ? Icons.refresh : Icons.play_arrow),
                                  ),
                                  if (_gameOver) ...[
                                    const SizedBox(height: 8),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Home'),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Controls
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_up, size: 40),
                  onPressed: () => _logic.setDirection(Direction.up),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.keyboard_arrow_left, size: 40),
                      onPressed: () => _logic.setDirection(Direction.left),
                    ),
                    const SizedBox(width: 40),
                    IconButton(
                      icon: const Icon(Icons.keyboard_arrow_right, size: 40),
                      onPressed: () => _logic.setDirection(Direction.right),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_down, size: 40),
                  onPressed: () => _logic.setDirection(Direction.down),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SnakePainter extends CustomPainter {
  final List<Offset> snake;
  final Offset food;
  final int gridSize;
  final Color snakeColor;
  final Color foodColor;

  SnakePainter({
    required this.snake,
    required this.food,
    required this.gridSize,
    required this.snakeColor,
    required this.foodColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (snake.isEmpty) return;
    
    final cellWidth = size.width / gridSize;
    final cellHeight = size.height / gridSize;
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw snake
    paint.color = snakeColor;
    for (int i = 0; i < snake.length; i++) {
      final part = snake[i];
      final rect = Rect.fromLTWH(
        part.dx * cellWidth,
        part.dy * cellHeight,
        cellWidth,
        cellHeight,
      );
      
      if (i == 0) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(cellWidth / 4)),
          paint,
        );
      } else {
        canvas.drawRect(
          rect.deflate(1), // Slight gap between segments
          paint,
        );
      }
    }

    // Draw food
    paint.color = foodColor;
    final foodRect = Rect.fromLTWH(
      food.dx * cellWidth,
      food.dy * cellHeight,
      cellWidth,
      cellHeight,
    );
    canvas.drawCircle(foodRect.center, cellWidth / 2.5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
