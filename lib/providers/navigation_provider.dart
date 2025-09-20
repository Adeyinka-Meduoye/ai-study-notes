import 'package:flutter_riverpod/flutter_riverpod.dart';

class NavigationStateNotifier extends StateNotifier<int> {
  NavigationStateNotifier() : super(0); // Default to Sign In (index 0)

  void setIndex(int index) {
    state = index;
  }
}

final navigationProvider = StateNotifierProvider<NavigationStateNotifier, int>((ref) {
  return NavigationStateNotifier();
});