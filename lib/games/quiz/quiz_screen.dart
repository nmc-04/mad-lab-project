import 'package:flutter/material.dart';
import '../../services/local_storage_service.dart';
import 'quiz_logic.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final QuizLogic _logic = QuizLogic();
  bool _coinsAwarded = false;

  void _onAnswerTap(int sequenceIndex) {
    if (_logic.selectedAnswer != null) return;

    setState(() {
      _logic.answerQuestion(sequenceIndex);
      if (_logic.gameOver) {
        _awardCoins();
      }
    });

    if (!_logic.gameOver) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            _logic.nextQuestion();
          });
        }
      });
    }
  }

  Future<void> _awardCoins() async {
    if (_coinsAwarded) return;
    _coinsAwarded = true;

    final coins = _logic.coinsEarned;
    if (coins > 0) {
      final currentCoins = LocalStorageService.getCoins();
      await LocalStorageService.setCoins(currentCoins + coins);
    }

    final currentHighScore = LocalStorageService.getHighScore('quiz');
    if (_logic.score > currentHighScore) {
      await LocalStorageService.setHighScore('quiz', _logic.score);
    }
    
    await LocalStorageService.incrementGamesPlayed();
  }

  void _resetGame() {
    setState(() {
      _logic.reset();
      _coinsAwarded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_logic.gameOver && _logic.selectedAnswer != null) {
      // Delay showing result screen slightly to show answer
      // But for simplicity, we just use the UI below until next button tapped...
      // Wait, there's no next button. The logic goes to result after delay.
    }

    if (_logic.gameOver && _logic.selectedAnswer == null) {
      return _buildResultScreen();
    }

    final currentQuestion = _logic.currentQuestion;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz (${_logic.currentIndex + 1}/${_logic.totalQuestions})'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Text(
              'Score: ${_logic.score}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            
            // Question text
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  currentQuestion.question,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 40),
            
            // Options
            ...currentQuestion.options.asMap().entries.map((entry) {
              final idx = entry.key;
              final optionText = entry.value;
              
              Color btnColor = Theme.of(context).cardColor;
              Color textColor = Colors.black87;
              
              if (_logic.selectedAnswer != null) {
                if (idx == currentQuestion.correctIndex) {
                  btnColor = Colors.green;
                  textColor = Colors.white;
                } else if (idx == _logic.selectedAnswer) {
                  btnColor = Colors.red;
                  textColor = Colors.white;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor,
                    foregroundColor: textColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    alignment: Alignment.centerLeft,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => _onAnswerTap(idx),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(optionText, style: const TextStyle(fontSize: 16)),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Results')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.emoji_events, size: 80, color: Colors.orange),
                const SizedBox(height: 24),
                const Text('Quiz Completed!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Text('Score: ${_logic.score}', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 8),
                Text('Coins Earned: +${_logic.coinsEarned}', style: const TextStyle(fontSize: 18, color: Colors.orange, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(child: ElevatedButton(onPressed: _resetGame, child: const Text('Play Again'))),
                    const SizedBox(width: 16),
                    Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Home'))),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

