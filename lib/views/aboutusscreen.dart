import 'package:flutter/material.dart';

//About Us Screen - Displays information about CelestView application
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //Adjust text colour based on current theme
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white70 : Colors.black87;

    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //App logo, name and version centered at the top
              Center(
                child: Column(
                  children: [
                    Image.asset('images/Celest_View_logo.png',
                        width: 80, height: 80),
                    const SizedBox(height: 10),
                    Text(
                      'CelestView',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('Version 1.0.0',
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey.shade500)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              //App description
              Text(
                'CelestView is a mobile application built to bring NASA\'s visual data to users in a simple and accessible way. The app allows users to browse the Astronomy Picture of the Day, explore NASA\'s Image and Video Library, and discover space facts. All media and data displayed in the app is sourced directly from NASA\'s publicly available APIs and CelestView does not own any of the content shown. The app was developed as part of an academic assignment for the Cross Platform Development module (CO2404) in the BSc Software Engineering programme at the University of Lancashire (ULan), demonstrating cross-platform development using Flutter with an MVC architecture and integration of real-world APIs. The developer is Vinuki Gunasekera, Student ID G21328042.',
                style: TextStyle(fontSize: 14, height: 1.7, color: textColor),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 12),
              //Copyright and data attribution footer
              Center(
                child: Text(
                  '© 2025 CelestView. Built with Flutter.\nData provided by NASA Open APIs.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                      height: 1.6),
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