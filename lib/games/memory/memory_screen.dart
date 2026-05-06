import 'package:flutter/material.dart';
import '../../services/local_storage_service.dart';
import 'memory_logic.dart';
import 'dart:async';

class MemoryScreen extends StatefulWidget {
  const MemoryScreen({super.key});

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> {
  final MemoryLogic _logic = MemoryLogic();
  int _score = 0;
  bool _coinsAwarded = false;

  void _onCardTap(int index) {
    if (_logic.gameOver) return;

    final status = _logic.flipCard(index);
    if (status > 0) {
      setState(() {});

      if (status == 2 || status == 3) {
        // Wait and check match
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            setState(() {
              if (status == 3) _logic.hideFlipped();
              _score = _logic.score;
              if (_logic.gameOver) {
                _awardCoins();
              }
            });
          }
        });
      }
    }
  }

  Future<void> _awardCoins() async {
    if (_coinsAwarded) return;
    _coinsAwarded = true;

    final coins = 15;
    if (coins > 0) {
      final currentCoins = LocalStorageService.getCoins();
      await LocalStorageService.setCoins(currentCoins + coins);
    }

    final currentHighScore = LocalStorageService.getHighScore('memory');
    if (_logic.score > currentHighScore) {
      await LocalStorageService.setHighScore('memory', _logic.score);
    }
    
    await LocalStorageService.incrementGamesPlayed();
  }

  void _resetGame() {
    setState(() {
      _logic.reset();
      _score = 0;
      _coinsAwarded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Score: $_score',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  'High Score: ${LocalStorageService.getHighScore("memory")}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _logic.cards.length,
              itemBuilder: (context, index) {
                
                
                return GestureDetector(
                  onTap: () => _onCardTap(index),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (widget, animation) {
                      return ScaleTransition(scale: animation, child: widget);
                    },
                    child: (!_logic.revealed[index] && !_logic.matched[index])
                        ? Container(
                            key: const ValueKey(1),
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Icon(Icons.question_mark, color: Colors.white),
                            ),
                          )
                        : Container(
                            key: const ValueKey(2),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _logic.matched[index] ? Colors.green : Theme.of(context).primaryColor,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                _logic.cards[index],
                                style: const TextStyle(fontSize: 32),
                              ),
                            ),
                          ),
                  ),
                );
              },
            ),
          ),
          
          if (_logic.gameOver) ...[
            Card(
              margin: const EdgeInsets.all(24),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text('You Won!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
                    const SizedBox(height: 8),
                    Text('Score: $_score', style: const TextStyle(fontSize: 18)),
                    const Text('Coins: +15', style: TextStyle(fontSize: 16, color: Colors.orange, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: ElevatedButton(onPressed: _resetGame, child: const Text('Play Again'))),
                        const SizedBox(width: 8),
                        Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Home'))),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
