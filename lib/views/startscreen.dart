import 'package:flutter/material.dart';
import 'package:g21328042_celestviewapp/views/signinscreen.dart';

//Entry point of the app, displays the start screen with logo, name, tagline and get started button.
class StartScreen extends StatelessWidget {
  //Pass theme management parametesr through to ensure settings are maintained during navigation flow
  final Function(bool) onToggleDarkMode;
  final bool darkMode;
 
  const StartScreen({
    super.key,
    required this.onToggleDarkMode,
    required this.darkMode,
  });
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A), 
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App logo
              Image.asset(
                'images/Celest_View_logo.png',
                width: 130,
                height: 130,
              ),
              const SizedBox(height: 16),
 
              // App name
              const Text(
                'CelestView',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
 
              // Tagline
              const Text(
                'Explore the Cosmos',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white60,
                ),
              ),
              const SizedBox(height: 60),
 
              // Get Started button
              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SignInScreen(
                        onToggleDarkMode: onToggleDarkMode,
                        darkMode: darkMode,
                      ),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0B3D91),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}