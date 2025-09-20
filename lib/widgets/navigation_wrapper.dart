import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/navigation_provider.dart';
import '../screens/home_screen.dart';
import '../screens/flashcard_study_screen.dart';
import '../screens/history_screen.dart';
import '../screens/profile_settings_screen.dart';
import '../screens/sign_in_screen.dart';

class NavigationWrapper extends ConsumerWidget {
  const NavigationWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationProvider);

    // Map the selectedIndex to screens
    Widget screen;
    if (selectedIndex < 2) {
      screen = const SignInScreen();
    } else {
      final screens = const [
        HomeScreen(),
        FlashcardStudyScreen(),
        HistoryScreen(),
        ProfileSettingsScreen(),
      ];
      // selectedIndex for bottom tabs: 2 -> Home, 3 -> Study, 4 -> History, 5 -> Profile
      screen = screens[selectedIndex - 2];
    }

    // Show BottomNavigationBar only for main app tabs
    final showBottomNav = selectedIndex >= 2;

    return Scaffold(
      body: screen,
      bottomNavigationBar: showBottomNav
          ? BottomNavigationBar(
              currentIndex: selectedIndex - 2,
              onTap: (index) =>
                  ref.read(navigationProvider.notifier).setIndex(index + 2),
              selectedItemColor: Theme.of(context).primaryColor,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Study'),
                BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
              ],
            )
          : null,
    );
  }
}