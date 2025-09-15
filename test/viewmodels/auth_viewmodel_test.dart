import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('Sign-in sets userId', () async {
    final viewModel = AuthViewModel();
    await viewModel.signIn('test@example.com', 'password');
    expect(viewModel.state.userId, 'guest_test@example.com');
  });

  test('Sign-up sets userId and userName', () async {
    final viewModel = AuthViewModel();
    await viewModel.signUp('John Doe', 'test@example.com', 'password');
    expect(viewModel.state.userId, 'guest_test@example.com');
    expect(viewModel.state.userName, 'John Doe');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('user_name'), 'John Doe');
  });
}