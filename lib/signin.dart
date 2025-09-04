// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  // This is where my checkBox logic is
  bool _isCheckBox = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // I want to create a method that will handle the sign-in logic
  void _signIn() {
    final email = _emailController.text;
    final password = _passwordController.text;

    // I will create a firebase auth and logic here soon

    // testing the logic
    print("Hey you just signin now: ");
    print("Email: $email");
    print("Password: $password");
  }

  // I want to a method here that diconstruct the function

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset("assets/icons/new_logo.svg", width: 120),
              SizedBox(height: 30),
              Text(
                "Welcome Back",
                style: TextStyle(color: Colors.white, fontSize: 29),
              ),
              Text(
                "Sign in to access smart, personalized\nreading journey spiced with AI made for you",
                style: TextStyle(color: Colors.white, fontSize: 9),
              ),
              SizedBox(height: 20),
              TextField(
                style: TextStyle(color: Colors.white),
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
                cursorColor: Colors.white,
              ),
              SizedBox(height: 16),

              // Passowrd input field here
              TextField(
                style: TextStyle(color: Colors.white),
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.lock_outlined),
                ),
                keyboardType: TextInputType.text,
                // keyboardType: ,
                obscureText: true,
                cursorColor: Colors.white,
              ),

              SizedBox(height: 9),
              // I want to create a checkbox here
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                    value: _isCheckBox,
                    onChanged: (bool? newValue) {
                      setState(() {
                        _isCheckBox = newValue ?? false;
                      });
                    },
                    activeColor: Colors.grey,
                  ),
                  
                  
                  Text(
                    "Remember me",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                    ),
                  ),
                    ],
                  ),
                  // forgot password
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot password?",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24),
              // Putting our sign-in button here
              ElevatedButton.icon(
                icon: Icon(Icons.brush_sharp, color: Colors.black),

                label: Text(
                  "Sign in",
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  // I am setting the button size here
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: const Color(0xFFE3FC59),
                ),
              ),

              SizedBox(height: 19),
              // I want to add a divider where I give the users option to login with different means
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "Or continue with",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey)),
                ],
              ),
              SizedBox(height: 22),
              // I want to add social media icons and their names as an alternative sign-in option
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.g_mobiledata_outlined, color: Colors.red),
                    label: Text(
                      "Google",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.apple_outlined, color: Colors.grey),
                    label: Text("Apple", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                      // SizedBox(width: 4),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Sign up",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
