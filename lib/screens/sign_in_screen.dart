import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/providers.dart';
import '../widgets/error_message.dart';
import '../utils/constants.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  SignInScreenState createState() => SignInScreenState();
}

class SignInScreenState extends ConsumerState<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Image.asset('assets/icons/new_logo.png', height: 100), // Add logo
              const SizedBox(height: 20),
              Text(AppConstants.appName, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 20),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: state.isLoading
                    ? null
                    : () async {
                        await ref.read(authViewModelProvider.notifier).signIn(
                              _emailController.text,
                              _passwordController.text,
                            );
                        if (ref.read(authViewModelProvider).userId != null) {
                          if (context.mounted){
                            Navigator.pushReplacementNamed(context, '/home');
                          }
                        }
                      },
                child: const Text('Sign In'),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/sign-up'),
                child: const Text('Don’t have an account? Sign Up'),
              ),
              if (state.isLoading) const CircularProgressIndicator(),
              if (state.error != null) ErrorMessage(message: state.error!),
            ],
          ),
        ),
      ),
    );
  }
}