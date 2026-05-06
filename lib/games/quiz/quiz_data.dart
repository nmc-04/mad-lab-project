/// Static quiz questions data
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

/// 20 general knowledge trivia questions
class QuizData {
  static const List<QuizQuestion> questions = [
    QuizQuestion(
      question: 'What is the largest planet in our solar system?',
      options: ['Mars', 'Jupiter', 'Saturn', 'Neptune'],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: 'What is the chemical symbol for gold?',
      options: ['Go', 'Gd', 'Au', 'Ag'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'Which country has the most population?',
      options: ['USA', 'India', 'China', 'Indonesia'],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: 'How many continents are there on Earth?',
      options: ['5', '6', '7', '8'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What is the speed of light (approx)?',
      options: ['300,000 km/s', '150,000 km/s', '500,000 km/s', '1,000,000 km/s'],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: 'Who painted the Mona Lisa?',
      options: ['Picasso', 'Van Gogh', 'Da Vinci', 'Michelangelo'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What is the tallest mountain in the world?',
      options: ['K2', 'Kangchenjunga', 'Mt. Everest', 'Lhotse'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'Which language has the most native speakers?',
      options: ['English', 'Spanish', 'Hindi', 'Mandarin Chinese'],
      correctIndex: 3,
    ),
    QuizQuestion(
      question: 'What is the smallest country in the world?',
      options: ['Monaco', 'Vatican City', 'San Marino', 'Liechtenstein'],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: 'How many bones are in the adult human body?',
      options: ['186', '206', '216', '226'],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: 'What is the capital of Japan?',
      options: ['Osaka', 'Kyoto', 'Tokyo', 'Nagoya'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'Which gas do plants absorb from the atmosphere?',
      options: ['Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Hydrogen'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What year did World War II end?',
      options: ['1943', '1944', '1945', '1946'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What is the hardest natural substance on Earth?',
      options: ['Gold', 'Iron', 'Diamond', 'Platinum'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'Which planet is known as the Red Planet?',
      options: ['Venus', 'Mars', 'Jupiter', 'Mercury'],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: 'What is the largest ocean on Earth?',
      options: ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
      correctIndex: 3,
    ),
    QuizQuestion(
      question: 'How many strings does a standard guitar have?',
      options: ['4', '5', '6', '8'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What is the boiling point of water in Celsius?',
      options: ['90°C', '95°C', '100°C', '110°C'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'Which animal is known as the King of the Jungle?',
      options: ['Tiger', 'Elephant', 'Lion', 'Bear'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What programming language is Flutter based on?',
      options: ['Java', 'Kotlin', 'Swift', 'Dart'],
      correctIndex: 3,
    ),
  ];
}
