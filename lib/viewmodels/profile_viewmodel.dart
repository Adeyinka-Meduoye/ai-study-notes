import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/storage_service.dart';

class ProfileState {
  final bool isDarkTheme;
  final bool isLoading;
  final String? error;

  ProfileState({
    this.isDarkTheme = false,
    this.isLoading = false,
    this.error,
  });

  ProfileState copyWith({
    bool? isDarkTheme,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class ProfileViewModel extends StateNotifier<ProfileState> {
  final StorageService storageService;

  ProfileViewModel(this.storageService) : super(ProfileState()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
    state = state.copyWith(isDarkTheme: isDarkTheme);
  }

  Future<void> toggleTheme(bool isDark) async {
    state = state.copyWith(isDarkTheme: isDark);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkTheme', isDark);
  }

  Future<void> clearData() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Failed to clear data: $e');
    }
  }
}