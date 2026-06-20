import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:g21328042_celestviewapp/views/startscreen.dart';
import 'package:g21328042_celestviewapp/apptheme.dart';

//Initialises Firebase bindings are initialised before any async operations.
Future<void> main() async {
  //Ensure Flutter bindings are initialised before any async operations
  WidgetsFlutterBinding.ensureInitialized();
  //Load .env file to access NASA API key
  await dotenv.load(fileName: '.env');
  //Initialise Firebase beffore app runs
  await Firebase.initializeApp(); 
  runApp(const CelestView());
}

//Root widget of CelestView application
class CelestView extends StatefulWidget {
  const CelestView({super.key});

  @override
  State<CelestView> createState() => _CelestViewState();
}

class _CelestViewState extends State<CelestView> {
  //Tracks if dark mode is enabled
  bool _darkMode = false;

  //Toggles dark mode on or off and rebuild app with new theme
  void _toggleDarkMode(bool value) {
    setState(() => _darkMode = value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CelestView',
      //Remove debug banner in top right corner
      debugShowCheckedModeBanner: false,
      //Apply light and dark themes in AppTheme
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      //Switch between light and dark theme
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      //Start app at Start Screen passing the dark mode toggle
      home: StartScreen(
        onToggleDarkMode: _toggleDarkMode,
        darkMode: _darkMode,
      ),
    );
  }
}