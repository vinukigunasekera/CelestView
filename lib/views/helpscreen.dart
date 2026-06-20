import 'package:flutter/material.dart';

//Help Screen - Displays instructions and contact info for users needing assistance with the app.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //Adjuust text color based on current theme 
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white70 : Colors.black87;

    return Scaffold(
      appBar: AppBar(title: const Text('Help Center')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Getting Started - Introduction information
              Text(
                'Getting Started',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'To get started, tap "Get Started" on the launch screen and either sign in with an existing account or create a new one using your email and password. Once signed in you will be taken to the home screen where you can access all features of the app.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 20),
              //Astronomy Picture of the Day information
              Text(
                'Astronomy Picture of the Day',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'The APOD screen loads today\'s NASA image automatically when opened. To view a different date tap the calendar icon in the top right and select any past date — future dates are not available. If NASA\'s content for that day is a video rather than an image, a link will be displayed which you can tap to view it. If the image fails to load please check your internet connection and try again.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 20),
              //Explore information
              Text(
                'Explore',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'The Explore screen loads NASA space images by default. Use the Images and Videos toggle at the top to switch between media types. Tapping a card will open the full NASA page for that item in your browser. You can save any item by tapping the Save button on the card.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 20),
              //Saved information
              Text(
                'Saved',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Items saved from APOD or Explore are stored locally on your device and will remain available even without an internet connection. Tap any saved item to view its full details and description. To remove an item tap the bookmark icon on the detail screen.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 20),
              //Account & Settings information
              Text(
                'Account & Settings',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'You can edit your username from the Profile screen. Dark mode can be toggled from the Settings screen. To log out use the hamburger menu or Settings. To delete your account go to Settings and tap Delete Account — note that Firebase requires a recent login before deletion so if it fails, log out and sign back in first.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 20),
              //Contact mock data
              Text(
                'Contact',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'For any questions or issues not covered here feel free to reach out at support@celestview.com.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 12),
              //Copyright footer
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