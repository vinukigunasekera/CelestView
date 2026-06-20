import 'package:flutter/material.dart';
import 'package:g21328042_celestviewapp/views/aboutusscreen.dart';
import 'package:g21328042_celestviewapp/views/helpscreen.dart';
import 'package:g21328042_celestviewapp/views/privacyscreen.dart';
import 'package:g21328042_celestviewapp/views/profilescreen.dart';
import 'package:g21328042_celestviewapp/views/startscreen.dart';
import '../controllers/auth_controller.dart';

//Setting including theme toggle, account management, and support links. Receives dark mode toggle from main app to update theme in real time.
class SettingsScreen extends StatefulWidget {
  //Callback to toggle dark mode in main app
  final Function(bool) onToggleDarkMode;
  final bool darkMode;

  const SettingsScreen({
    super.key,
    required this.onToggleDarkMode,
    required this.darkMode,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final AuthController _authController = AuthController();
  bool _notificationsEnabled = true;
  late bool _darkModeEnabled;

  @override
  void initState() {
    super.initState();
    //Initialize dark mode state from widget property passed from main app
    _darkModeEnabled = widget.darkMode;
  }

  //Handles user logout by clearing session and resetting navigation stack
  Future<void> _onLogOut() async {
    await _authController.signOut();
    if (!mounted) return;
    //ensures user cannot navigate back to authenticated screens after log out
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => StartScreen(
          onToggleDarkMode: widget.onToggleDarkMode,
          darkMode: _darkModeEnabled,
        ),
      ),
      (_) => false,
    );
  }

  //Triggers confirmation dialog before deleting account, then clears session and resets navigation stack if confirmed
  void _onDeleteAccount() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _authController.deleteAccount();
              if (!mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => StartScreen(
                    onToggleDarkMode: widget.onToggleDarkMode,
                    darkMode: _darkModeEnabled,
                  ),
                ),
                (_) => false,
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          // Profile section - navigates to profile screen for user detail editing
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: Text(
                    AuthController().getUsername().isNotEmpty
                        ? AuthController().getUsername()[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              title: const Text(
                'Profile',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: const Text('View and edit your profile'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Scaffold(
                    appBar: AppBar(title: const Text('Profile')),
                    body: const ProfileScreen(),
                  ),
                ),
              ),
            ),
          ),
          const Divider(),

          // Notifications toggle - not implemented
          _sectionHeader('Notifications'),
          ListTile(
            title: const Text('Notifications'),
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: (val) => setState(() => _notificationsEnabled = val),
            ),
          ),
          const Divider(),

          // Manages Dark/Light mode switching via global callback
          _sectionHeader('Appearance'),
          ListTile(
            title: const Text('Dark Mode'),
            trailing: Switch(
              value: _darkModeEnabled,
              onChanged: (val) {
                setState(() => _darkModeEnabled = val);
                widget.onToggleDarkMode(val);
              },
            ),
          ),
          const Divider(),

          //More Info & Support
          _sectionHeader('More Info & Support'),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Help Center'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HelpScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacy & Policies'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PrivacyScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About Us'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutScreen()),
            ),
          ),
          const Divider(),

          // Acount Actions
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Log Out'),
            onTap: _onLogOut,
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text('Delete Account',
                style: TextStyle(color: Colors.red)),
            onTap: _onDeleteAccount,
          ),
        ],
      ),
    );
  }

  //Helper method to create consistent styling for settings section titles
  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          fontSize: 13,
        ),
      ),
    );
  }
}