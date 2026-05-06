/// Represents a user profile in PLAYVERSE
class UserModel {
  final String username;
  final int totalCoins;
  final int gamesPlayed;

  const UserModel({
    this.username = 'Player',
    this.totalCoins = 0,
    this.gamesPlayed = 0,
  });

  UserModel copyWith({
    String? username,
    int? totalCoins,
    int? gamesPlayed,
  }) {
    return UserModel(
      username: username ?? this.username,
      totalCoins: totalCoins ?? this.totalCoins,
      gamesPlayed: gamesPlayed ?? this.gamesPlayed,
    );
  }
}
