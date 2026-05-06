import 'dart:math';

/// Memory card matching game logic
class MemoryLogic {
  static const int totalPairs = 8;
  static const int totalCards = totalPairs * 2;

  /// The emoji/icon identifiers for each card
  List<String> cards = [];

  /// Which cards are face up
  List<bool> revealed = List.filled(totalCards, false);

  /// Which cards have been matched
  List<bool> matched = List.filled(totalCards, false);

  /// Indices of currently flipped (but not yet matched) cards
  List<int> flippedIndices = [];

  int moves = 0;
  int matchedPairs = 0;
  bool gameOver = false;
  bool isProcessing = false; // Lock during flip-back delay

  /// Available icons for cards
  static const List<String> _icons = [
    '🎮', '🚀', '⭐', '🔥', '💎', '🌈', '🎯', '🎪',
    '🦄', '🍕', '🎸', '🏆',
  ];

  MemoryLogic() {
    reset();
  }

  /// Shuffle and create card pairs
  void reset() {
    final selected = List<String>.from(_icons)..shuffle(Random());
    final pairIcons = selected.sublist(0, totalPairs);

    cards = [...pairIcons, ...pairIcons]..shuffle(Random());
    revealed = List.filled(totalCards, false);
    matched = List.filled(totalCards, false);
    flippedIndices = [];
    moves = 0;
    matchedPairs = 0;
    gameOver = false;
    isProcessing = false;
  }

  /// Flip a card at given index. Returns:
  /// - 0: invalid flip
  /// - 1: first card flipped
  /// - 2: second card flipped (match)
  /// - 3: second card flipped (no match — will flip back)
  int flipCard(int index) {
    if (isProcessing || revealed[index] || matched[index]) return 0;

    revealed[index] = true;
    flippedIndices.add(index);

    if (flippedIndices.length == 1) {
      return 1; // First card
    }

    // Second card flipped
    moves++;
    final first = flippedIndices[0];
    final second = flippedIndices[1];

    if (cards[first] == cards[second]) {
      // Match!
      matched[first] = true;
      matched[second] = true;
      matchedPairs++;
      flippedIndices.clear();

      if (matchedPairs == totalPairs) {
        gameOver = true;
      }
      return 2;
    }

    // No match — caller should wait ~1s then call hideFlipped()
    return 3;
  }

  /// Hide the two flipped non-matching cards
  void hideFlipped() {
    for (final i in flippedIndices) {
      revealed[i] = false;
    }
    flippedIndices.clear();
    isProcessing = false;
  }

  /// Score based on how few moves were used
  int get score {
    if (!gameOver) return 0;
    // Max score = 1000, decrement per extra move beyond optimal
    final optimal = totalPairs;
    final penalty = (moves - optimal).clamp(0, 100) * 10;
    return (1000 - penalty).clamp(100, 1000);
  }
}
