import 'package:flutter/material.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(child: Text("Create Your Account")),
          Center(
            child: Text(
              "Create your account to explore exciting study experience",
            ),
          ),
        ],
      ),
    );
  }
}
