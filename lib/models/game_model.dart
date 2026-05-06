import 'package:flutter/material.dart';

/// Represents a game in the PLAYVERSE arcade
class GameModel {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final String route;
  final int highScore;

  const GameModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.route,
    this.highScore = 0,
  });

  GameModel copyWith({int? highScore}) {
    return GameModel(
      id: id,
      title: title,
      description: description,
      icon: icon,
      route: route,
      highScore: highScore ?? this.highScore,
    );
  }

  /// Pre-defined list of all games in the app
  static List<GameModel> allGames() {
    return const [
      GameModel(
        id: 'tic_tac_toe',
        title: 'Tic Tac Toe',
        description: 'Classic X and O battle',
        icon: Icons.grid_3x3_rounded,
        route: '/game/tic_tac_toe',
      ),
      GameModel(
        id: 'snake',
        title: 'Snake Game',
        description: 'Eat, grow, survive!',
        icon: Icons.pest_control_rounded,
        route: '/game/snake',
      ),
      GameModel(
        id: 'game_2048',
        title: '2048',
        description: 'Merge tiles to 2048',
        icon: Icons.view_comfy_alt_rounded,
        route: '/game/2048',
      ),
      GameModel(
        id: 'memory',
        title: 'Memory Cards',
        description: 'Match the hidden pairs',
        icon: Icons.style_rounded,
        route: '/game/memory',
      ),
      GameModel(
        id: 'quiz',
        title: 'Quiz Master',
        description: 'Test your knowledge',
        icon: Icons.quiz_rounded,
        route: '/game/quiz',
      ),
    ];
  }
}
