import 'package:flutter/material.dart';
import 'signup_choice_screen.dart';
import 'login_screen.dart';

class OpeningScreen extends StatelessWidget {
  // --- ADD THIS LINE ---
  const OpeningScreen({super.key});
  // --------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 60),
              const Icon(Icons.auto_awesome, size: 72, color: Colors.black87),
              const SizedBox(height: 24),
              const Text(
                'Explore the app',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Keep your finances in one place and always under control.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => LoginScreen()));
                },
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48)),
                child: const Text("Sign In"),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => SignupChoiceScreen()));
                },
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48)),
                child: const Text("Create account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}