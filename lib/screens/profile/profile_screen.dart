import 'package:flutter/material.dart';
import '../../models/game_model.dart';
import '../../services/local_storage_service.dart';

/// Simple Profile screen showing high scores and stats
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  bool _isEditing = false;
  late String _username;
  late int _coins;
  late int _gamesPlayed;

  @override
  void initState() {
    super.initState();
    _username = LocalStorageService.getUsername();
    _coins = LocalStorageService.getCoins();
    _gamesPlayed = LocalStorageService.getGamesPlayed();
    
    _nameController = TextEditingController(text: _username);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveUsername() async {
    final name = _nameController.text.trim();
    if (name.isNotEmpty) {
      await LocalStorageService.setUsername(name);
      setState(() {
        _username = name;
        _isEditing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final games = GameModel.allGames();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 60),
            ),
            const SizedBox(height: 16),
            // Username
            if (_isEditing)
              SizedBox(
                width: 200,
                child: TextField(
                  controller: _nameController,
                  autofocus: true,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.check, color: Colors.green),
                      onPressed: _saveUsername,
                    ),
                  ),
                  onSubmitted: (_) => _saveUsername(),
                ),
              )
            else
              GestureDetector(
                onTap: () => setState(() => _isEditing = true),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _username,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.edit, size: 18, color: Colors.grey),
                  ],
                ),
              ),
            const SizedBox(height: 32),

            // Stats
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.monetization_on,
                    label: 'Coins',
                    value: '$_coins',
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.sports_esports,
                    label: 'Played',
                    value: '$_gamesPlayed',
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // High scores
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'High Scores',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            ...games.map((game) {
              final highScore = LocalStorageService.getHighScore(game.id);
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(game.icon, color: Theme.of(context).primaryColor),
                  title: Text(game.title),
                  trailing: Text(
                    '$highScore',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 32),
            
            // Logout Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () async {
                  await LocalStorageService.setLoggedIn(false);
                  if (!context.mounted) return;
                  Navigator.of(context).pushNamedAndRemoveUntil('/auth', (route) => false);
                },
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text('Log Out', style: TextStyle(color: Colors.red)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
