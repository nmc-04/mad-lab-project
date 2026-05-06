# Playverse Application Overview

## Introduction
**Playverse** is a localized mini-arcade Flutter application containing five built-in interactive games. It is designed with a modern, clean, Material 3 aesthetic. The app acts as a standalone platform where users can log in offline, play various classic games, earn in-game coins, and track their high scores.

---

## Technical Stack & Libraries Used
This project prioritizes a low-level, beginner-friendly architecture avoiding heavy state management boilerplate, relying natively on standard Flutter tools.

- **Flutter / Dart SDK**: Core framework used to build cross-platform mobile views and business logic.
- **shared_preferences (Pub.dev Library)**: The ONLY external library used. It is utilized to securely persist small amounts of user data (offline login, high scores, coin wallets, settings) directly onto the local device memory.
- **ValueNotifier**: Native Flutter interface used to trigger light and dark theme toggles globally without heavy third-party providers.

---

## Code Architecture & Structure

The codebase is modularized by feature. Here is a structural explanation of each major component:

### 1. Core Services & State
**`lib/services/local_storage_service.dart`**
This file is the backbone of the application. Instead of relying on a backend database, this class acts as a central static registry wrapping `SharedPreferences`.
- **Methods**: `isLoggedIn()`, `setCoins()`, `getHighScore()`, `setDarkMode()`.
- **Why**: Keeps read/write actions synchronous and universally accessible by any game screen without passing properties down complex widget trees.

**`lib/main.dart`**
The root of the Flutter app. 
- It initializes `LocalStorageService`.
- Uses a `ValueListenableBuilder` listening to `themeNotifier` to instantly redraw the app if Dark Mode is toggled.
- Declares the standard page routing map (`/auth`, `/home`, `/profile`).

### 2. General application Screens
**`lib/screens/splash/splash_screen.dart`**
- A transient screen displayed for 2 seconds when the app opens.
- Checks if the user has an active session via `LocalStorageService.isLoggedIn()`. It dynamically routes the user to `/auth` if false, or `/home` if true.

**`lib/screens/auth/auth_screen.dart`**
- A robust standalone authentication screen managing `Login` and `Sign Up` forms using Flutter's Native `FormState`.
- It saves configured usernames and passwords to local storage simulating a database, enforcing a locked authentication boundary.

**`lib/screens/home/home_screen.dart`**
- Generates a scrollable `GridView` mapping over `GameModel.allGames()`.
- Utilizes simple `Card` widgets (inside `GameCard`) to dynamically render buttons that navigate to individual game screens.

**`lib/screens/profile/profile_screen.dart`**
- Queries high scores and total coins from local storage to display a user's local statistics. 
- Contains a "Log Out" button at the bottom that destroys the active session and bounces the user back to the Auth Screen.

### 3. Integrated Games
Each game uses a rigorous MVC (Model-View-Controller) structure where the "Logic" (Controller) is decoupled from the "Screen" (View).

**Tic Tac Toe (`lib/games/tic_tac_toe/`)**
- Uses a basic 3x3 `List<List<String>>` grid in its logic class.
- The UI triggers `setState()` upon grid clicks and tests lines vertically and horizontally for 'X' or 'O' wins.

**Snake (`lib/games/snake/`)**
- **Logic**: Tracks movements based on an internal `Timer` tick. The snake is an array of `Point<int>` coordinates.
- **View**: A highly customized screen executing a native `CustomPainter` to draw green rounded rectangles upon the 2D canvas representing the snake body and food.

**2048 (`lib/games/game_2048/`)**
- **Logic**: Manages matrix merges using math calculations mapping arrays left/right/up/down when a user completes a directional gesture.
- **View**: A `GestureDetector` parsing `DragEndDetails` wraps a standard native `GridView.builder` rendering colored numeric blocks.

**Memory Match (`lib/games/memory/`)**
- **Logic**: Shuffles an array of emojis into pairs and tracks whether a specific indexed card is `hidden`, `revealed`, or `matched`.
- **View**: Utilizes `AnimatedSwitcher` to create smooth size/flip transition effects when a card is tapped.

**Quiz (`lib/games/quiz/`)**
- A straightforward Question/Answer system. Displays a static class of trivia questions, evaluates the tapped `ElevatedButton` against a correct index, tallies the score, and converts winning values into Arcade Coins.
