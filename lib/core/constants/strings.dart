/// App-wide string constants
class AppStrings {
  AppStrings._();

  static const String appName = 'PLAYVERSE';
  static const String tagline = 'Your Offline Arcade';

  // Screen titles
  static const String home = 'Home';
  static const String profile = 'Profile';
  static const String settings = 'Settings';

  // Game names
  static const String ticTacToe = 'Tic Tac Toe';
  static const String snake = 'Snake Game';
  static const String game2048 = '2048';
  static const String memory = 'Memory Cards';
  static const String quiz = 'Quiz Master';

  // Game descriptions
  static const String ticTacToeDesc = 'Classic X and O battle';
  static const String snakeDesc = 'Eat, grow, survive!';
  static const String game2048Desc = 'Merge tiles to 2048';
  static const String memoryDesc = 'Match the hidden pairs';
  static const String quizDesc = 'Test your knowledge';

  // Messages
  static const String gameOver = 'Game Over';
  static const String youWin = 'You Win! 🎉';
  static const String youLose = 'You Lose!';
  static const String draw = "It's a Draw!";
  static const String score = 'Score';
  static const String highScore = 'High Score';
  static const String coinsEarned = 'Coins Earned';
  static const String retry = 'Play Again';
  static const String backToHome = 'Back to Home';
  static const String totalCoins = 'Total Coins';
  static const String gamesPlayed = 'Games Played';
  static const String editUsername = 'Tap to edit';

  // Settings
  static const String sound = 'Sound Effects';
  static const String darkMode = 'Dark Mode';
  static const String about = 'About';
  static const String aboutText =
      'PLAYVERSE v1.0.0\n\nA multi-game offline arcade app.\nBuilt with Flutter ❤️';

  // Storage keys
  static const String keyCoins = 'total_coins';
  static const String keyUsername = 'username';
  static const String keyGamesPlayed = 'games_played';
  static const String keySound = 'sound_enabled';
  static const String keyDarkMode = 'dark_mode';
  static const String keyHighScorePrefix = 'high_score_';
}
