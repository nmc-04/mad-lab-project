import 'package:flutter/material.dart';
import '../../core/constants/strings.dart';
import '../../models/game_model.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/game_card.dart';

/// Main home screen with game grid
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final games = GameModel.allGames();

    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: AppStrings.appName,
            onProfileTap: () {
              Navigator.pushNamed(context, '/profile').then((_) => setState(() {}));
            },
            onSettingsTap: () {
              Navigator.pushNamed(context, '/settings').then((_) => setState(() {}));
            },
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'Choose Your Game',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: 0.95,
                      ),
                      itemCount: games.length,
                      itemBuilder: (context, index) {
                        return GameCard(
                          game: games[index],
                          onTap: () {
                            Navigator.pushNamed(context, games[index].route)
                                .then((_) => setState(() {}));
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
