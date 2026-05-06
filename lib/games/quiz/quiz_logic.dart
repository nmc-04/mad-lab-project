import 'quiz_data.dart';

/// Quiz game logic
class QuizLogic {
  final List<QuizQuestion> questions;
  int currentIndex = 0;
  int correctAnswers = 0;
  int totalQuestions = 0;
  bool gameOver = false;
  int? selectedAnswer; // The answer selected for current question

  QuizLogic() : questions = List.from(QuizData.questions)..shuffle() {
    totalQuestions = questions.length;
  }

  /// Get current question
  QuizQuestion get currentQuestion => questions[currentIndex];

  /// Answer current question, returns true if correct
  bool answerQuestion(int optionIndex) {
    if (gameOver || selectedAnswer != null) return false;

    selectedAnswer = optionIndex;
    if (optionIndex == currentQuestion.correctIndex) {
      correctAnswers++;
      return true;
    }
    return false;
  }

  /// Move to next question
  void nextQuestion() {
    selectedAnswer = null;
    currentIndex++;
    if (currentIndex >= questions.length) {
      gameOver = true;
    }
  }

  /// Total score
  int get score => correctAnswers * 50;

  /// Coins = 2 per correct answer
  int get coinsEarned => correctAnswers * 2;

  /// Reset the quiz
  void reset() {
    questions.shuffle();
    currentIndex = 0;
    correctAnswers = 0;
    gameOver = false;
    selectedAnswer = null;
  }

  /// Progress string
  String get progress => '${currentIndex + 1} / $totalQuestions';
}
