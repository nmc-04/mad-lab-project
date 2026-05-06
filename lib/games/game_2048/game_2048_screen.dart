import 'package:flutter/material.dart';
import '../../services/local_storage_service.dart';
import 'game_2048_logic.dart';

class Game2048Screen extends StatefulWidget {
  const Game2048Screen({super.key});

  @override
  State<Game2048Screen> createState() => _Game2048ScreenState();
}

class _Game2048ScreenState extends State<Game2048Screen> {
  final Game2048Logic _logic = Game2048Logic();
  bool _coinsAwarded = false;

  void _onSwipe(DragEndDetails details) {
    if (_logic.gameOver) return;

    final dx = details.velocity.pixelsPerSecond.dx;
    final dy = details.velocity.pixelsPerSecond.dy;

    if (dx.abs() > dy.abs()) {
      if (dx > 0) {
        _makeMove(Direction2048.right);
      } else {
        _makeMove(Direction2048.left);
      }
    } else {
      if (dy > 0) {
        _makeMove(Direction2048.down);
      } else {
        _makeMove(Direction2048.up);
      }
    }
  }

  void _makeMove(Direction2048 direction) {
    setState(() {
      final changed = _logic.swipe(direction);
      if (changed && _logic.gameOver) {
        _awardCoins();
      }
    });
  }

  Future<void> _awardCoins() async {
    if (_coinsAwarded) return;
    _coinsAwarded = true;

    final coins = _logic.score ~/ 10;
    if (coins > 0) {
      final currentCoins = LocalStorageService.getCoins();
      await LocalStorageService.setCoins(currentCoins + coins);
    }

    final currentHighScore = LocalStorageService.getHighScore('game_2048');
    if (_logic.score > currentHighScore) {
      await LocalStorageService.setHighScore('game_2048', _logic.score);
    }
    
    await LocalStorageService.incrementGamesPlayed();
  }

  void _resetGame() {
    setState(() {
      _logic.reset();
      _coinsAwarded = false;
    });
  }

  Color _getTileColor(int value) {
    switch (value) {
      case 2: return Colors.orange[100]!;
      case 4: return Colors.orange[200]!;
      case 8: return Colors.orange[300]!;
      case 16: return Colors.orange[400]!;
      case 32: return Colors.orange[500]!;
      case 64: return Colors.orange[600]!;
      case 128: return Colors.orange[700]!;
      case 256: return Colors.orange[800]!;
      case 512: return Colors.orange[900]!;
      case 1024: return Colors.red[700]!;
      case 2048: return Colors.red[900]!;
      default: return Theme.of(context).cardColor;
    }
  }

  Color _getTextColor(int value) {
    return value <= 4 ? Colors.black87 : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('2048'),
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
                  'High Score: ${LocalStorageService.getHighScore("game_2048")}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Center(
              child: GestureDetector(
                onPanEnd: _onSwipe,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                          ),
                          itemCount: 16,
                          itemBuilder: (context, index) {
                            final x = index % 4;
                            final y = index ~/ 4;
                            final value = _logic.grid[y][x];

                            return Container(
                              decoration: BoxDecoration(
                                color: value == 0 ? Colors.grey[400] : _getTileColor(value),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: value == 0
                                    ? null
                                    : Text(
                                        '$value',
                                        style: TextStyle(
                                          color: _getTextColor(value),
                                          fontSize: value > 512 ? 20 : 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            );
                          },
                        ),
                        
                        // Game Over Overlay
                        if (_logic.gameOver)
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Game Over!',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: _resetGame,
                                    child: const Text('Try Again'),
                                  ),
                                  const SizedBox(height: 8),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Home', style: TextStyle(color: Colors.white)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: IconButton(
              icon: const Icon(Icons.refresh, size: 32),
              onPressed: _resetGame,
            ),
          ),
        ],
      ),
    );
  }
}
