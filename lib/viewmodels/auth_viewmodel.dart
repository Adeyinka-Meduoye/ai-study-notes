import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthState {
  final bool isLoading;
  final String? error;
  final String? userId;
  final String? userName; // Add name field

  AuthState({
    this.isLoading = false,
    this.error,
    this.userId,
    this.userName,
  });

  AuthState copyWith({
    bool? isLoading,
    String? error,
    String? userId,
    String? userName,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
    );
  }
}

class AuthViewModel extends StateNotifier<AuthState> {
  AuthViewModel() : super(AuthState());

  Future<void> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await Future.delayed(const Duration(seconds: 1)); // Mimic API call
      state = state.copyWith(isLoading: false, userId: 'guest_$email');
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Sign-in failed: $e');
    }
  }

  Future<void> signUp(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await Future.delayed(const Duration(seconds: 1)); // Mimic API call
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', name); // Store name locally
      state = state.copyWith(
        isLoading: false,
        userId: 'guest_$email',
        userName: name,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Sign-up failed: $e');
    }
  }
}