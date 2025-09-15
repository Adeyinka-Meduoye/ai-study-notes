import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studynote/services/storage_service.dart';
import 'package:studynote/viewmodels/profile_viewmodel.dart';

void main() {
  test('Toggle theme saves to SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    final viewModel = ProfileViewModel(storageService);
    await viewModel.toggleTheme(true);
    expect(viewModel.state.isDarkTheme, true);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('isDarkTheme'), true);
  });
}