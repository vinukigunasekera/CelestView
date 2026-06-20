import 'package:flutter/material.dart';

//Privacy screen - stateless widget that display app's privacy policy and data handling
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //Dynamically checks current theme brightness to adjust text color 
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white70 : Colors.black87;

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy & Policies')),
      body: SafeArea(
        child: SingleChildScrollView(
          //SingleChildScrollView ensures the text is scrollable on smaller screens
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Last updated: March 2025',
                style:
                    TextStyle(fontSize: 13, color: Colors.grey.shade500),
              ),
              const SizedBox(height: 16),
              const Divider(), //Visual divider
              const SizedBox(height: 16),
              Text(
                'CelestView takes your privacy seriously. When you create an account, we collect only your email address and password, which are stored securely through Firebase Authentication. We do not collect your name, location, or any other personal information. Your credentials are used solely to authenticate you within the app and are never shared, sold, or distributed to any third parties. The app makes use of Firebase Authentication for secure login and account management, and NASA\'s Open APIs for all image, video and astronomy data. No personal data is shared with NASA. Your account data is stored on Firebase servers and the app does not store any personal information locally on your device beyond basic preferences such as dark mode. You may delete your account at any time through the Settings screen, upon which all your data will be permanently removed. This policy may be updated occasionally and continued use of CelestView after any changes constitutes your acceptance of the updated policy.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 12),
              //Footer containing copyright information
              Center(
                child: Text(
                  '© 2025 CelestView. All rights reserved.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 12, color: Colors.grey.shade500),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}