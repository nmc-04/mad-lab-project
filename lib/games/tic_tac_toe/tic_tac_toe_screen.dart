import 'package:flutter/material.dart';
import '../../services/local_storage_service.dart';
import 'tic_tac_toe_logic.dart';

/// Tic Tac Toe game screen
class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  final TicTacToeLogic _logic = TicTacToeLogic();
  bool _showResult = false;
  bool _coinsAwarded = false;

  void _onCellTap(int index) {
    if (_logic.gameOver) return;

    setState(() {
      _logic.makeMove(index);
      if (_logic.gameOver) {
        _showResult = true;
        _awardCoins();
      }
    });
  }

  Future<void> _awardCoins() async {
    if (_coinsAwarded) return;
    _coinsAwarded = true;

    final won = _logic.winner == 1;
    final coins = won ? 10 : (_logic.winner == 0 ? 5 : 0);

    if (coins > 0) {
      final currentCoins = LocalStorageService.getCoins();
      await LocalStorageService.setCoins(currentCoins + coins);
    }

    final currentHighScore = LocalStorageService.getHighScore('tic_tac_toe');
    if (_logic.score > currentHighScore) {
      await LocalStorageService.setHighScore('tic_tac_toe', _logic.score);
    }
    
    await LocalStorageService.incrementGamesPlayed();
  }

  void _resetGame() {
    setState(() {
      _logic.reset();
      _showResult = false;
      _coinsAwarded = false;
    });
  }

  String _getResultText() {
    if (_logic.winner == 1) return 'You Win! 🎉';
    if (_logic.winner == 2) return 'You Lose!';
    return "It's a Draw!";
  }

  @override
  Widget build(BuildContext context) {
    final winLine = _logic.getWinningLine();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Status text
          Text(
            _logic.gameOver
                ? _getResultText()
                : (_logic.isPlayerTurn ? 'Your Turn (X)' : 'AI Thinking...'),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),

          // Game board
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    final isWinCell = winLine?.contains(index) ?? false;
                    return _buildCell(index, isWinCell);
                  },
                ),
              ),
            ),
          ),
          const Spacer(),

          // Result overlay
          if (_showResult) ...[
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      'Score: ${_logic.score}',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Coins: +${_logic.winner == 1 ? 10 : (_logic.winner == 0 ? 5 : 0)}',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            label: const Text('Retry'),
                            onPressed: _resetGame,
                            icon: const Icon(Icons.refresh),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            label: const Text('Home'),
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.home),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildCell(int index, bool isWinCell) {
    final value = _logic.board[index];
    final color = isWinCell
        ? Colors.green.withValues(alpha: 0.3)
        : Theme.of(context).scaffoldBackgroundColor;

    return GestureDetector(
      onTap: () => _onCellTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
          border: isWinCell ? Border.all(color: Colors.green, width: 2) : null,
        ),
        child: Center(
          child: value == 0
              ? const SizedBox.shrink()
              : Text(
                  value == 1 ? 'X' : 'O',
                  style: TextStyle(
                    color: value == 1 ? Colors.blue : Colors.red,
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                  ),
                ),
        ),
      ),
    );
  }
}
