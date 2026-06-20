import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g21328042_celestviewapp/views/startscreen.dart';
import 'package:g21328042_celestviewapp/views/helpscreen.dart';
import 'package:g21328042_celestviewapp/views/privacyscreen.dart';
import 'package:g21328042_celestviewapp/views/aboutusscreen.dart';

void main() {

  //Start Screen Tests
  group('StartScreen', () {
    testWidgets('Shows app name CelestView', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: StartScreen(
          onToggleDarkMode: (_) {},
          darkMode: false,
        ),
      ));
      expect(find.text('CelestView'), findsOneWidget);
    });

    testWidgets('Shows tagline Explore the Cosmos', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: StartScreen(
          onToggleDarkMode: (_) {},
          darkMode: false,
        ),
      ));
      expect(find.text('Explore the Cosmos'), findsOneWidget);
    });

    testWidgets('Shows Get Started button', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: StartScreen(
          onToggleDarkMode: (_) {},
          darkMode: false,
        ),
      ));
      expect(find.text('Get Started'), findsOneWidget);
    });
  });

  //Help Screen Tests
  group('HelpScreen', () {
    testWidgets('Shows Getting Started section', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: HelpScreen(),
      ));
      expect(find.text('Getting Started'), findsOneWidget);
    });

    testWidgets('Shows Explore section', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: HelpScreen(),
      ));
      await tester.scrollUntilVisible(find.text('Explore'), 100);
      expect(find.text('Explore'), findsOneWidget);
    });

    testWidgets('Shows Saved section', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: HelpScreen(),
      ));
      await tester.scrollUntilVisible(find.text('Saved'), 100);
      expect(find.text('Saved'), findsOneWidget);
    });
  });

  // Privacy Screen Tests 
  group('PrivacyScreen', () {
    testWidgets('Shows Privacy and Policies title', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: PrivacyScreen(),
      ));
      expect(find.text('Privacy & Policies'), findsOneWidget);
    });

    testWidgets('Shows copyright footer', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: PrivacyScreen(),
      ));
      await tester.scrollUntilVisible(
          find.text('© 2025 CelestView. All rights reserved.'), 100);
      expect(
          find.text('© 2025 CelestView. All rights reserved.'), findsOneWidget);
    });
  });

  //About Screen Tests 
  group('AboutScreen', () {
    testWidgets('Shows CelestView name', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: AboutScreen(),
      ));
      expect(find.text('CelestView'), findsOneWidget);
    });

    testWidgets('Shows version number', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: AboutScreen(),
      ));
      expect(find.text('Version 1.0.0'), findsOneWidget);
    });
  });

}