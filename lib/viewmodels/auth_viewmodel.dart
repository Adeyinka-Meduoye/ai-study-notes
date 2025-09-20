import 'package:ai_study_notes/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

class AuthState {
  final bool isLoading;
  final String? userId;
  final String? userName;
  final String? error;

  const AuthState({
    this.isLoading = false,
    this.userId,
    this.userName,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    String? userId,
    String? userName,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      error: error,
    );
  }
}

class AuthViewModel extends StateNotifier<AuthState> {
  final AuthService _authService;

  AuthViewModel(this._authService) : super(const AuthState());

  /// Sign Up
  Future<bool> signUp(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await _authService.signUp(name, email, password);
      if (user != null) {
        state = state.copyWith(
          isLoading: false,
          userId: user.uid,
          userName: user.displayName ?? name,
        );
        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Sign up failed. Please try again.',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  /// Sign In
  Future<bool> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await _authService.signIn(email, password);
      if (user != null) {
        state = state.copyWith(
          isLoading: false,
          userId: user.uid,
          userName: user.displayName ?? user.email,
        );
        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Invalid credentials. Please try again.',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  /// Sign Out
  Future<void> signOut() async {
    await _authService.signOut();
    state = const AuthState();
  }
}

/// Provider
final authViewModelProvider =
    StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthViewModel(authService);
});
