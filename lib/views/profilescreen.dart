import 'package:flutter/material.dart';
import 'package:g21328042_celestviewapp/views/savedscreen.dart';
import '../controllers/auth_controller.dart';

//Profile screen - stateful widget that displays account details and providers profile management options
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  //Instance of AuthController to ahndle Firbase user data
  final AuthController _authController = AuthController();
  late String _username;
  late String _email;

  @override
  void initState() {
    super.initState();
    //Initialize user details from AuthController
    _username = _authController.getUsername();
    _email = _authController.getEmail() ?? '';
  }

  /// Show dialog to edit username only
  void _editProfile() {
    final usernameController = TextEditingController(text: _username);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Username'),
        content: TextField(
          controller: usernameController,
          decoration: const InputDecoration(
            labelText: 'Username',
            hintText: 'Enter new username',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final newUsername = usernameController.text.trim();
              //Prevent unneccessart API calls if name hasnt changed or is empty
              if (newUsername.isEmpty || newUsername == _username) {
                Navigator.pop(context);
                return;
              }

              //Update the username via Firebase and handle potential errors
              final error =
                  await _authController.updateUsername(newUsername);
              if (!mounted) return;
              Navigator.pop(context);
              if (error != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error)));
              } else {
                setState(() => _username = newUsername);
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Username updated!')));
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Profile header with avatar, username and email
        Container(
          color: Theme.of(context).colorScheme.surface,
          padding:
              const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(
                  _username.isNotEmpty ? _username[0].toUpperCase() : '?',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _username,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _email,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // Saved screen navigation
        ListTile(
          leading: Icon(Icons.bookmark,
              color: Theme.of(context).colorScheme.primary),
          title: const Text('Saved'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SavedScreen()),
          ),
        ),
        const Divider(height: 1),

        // Edit profile - only allows changing username to keep things simple
        ListTile(
          leading: Icon(Icons.edit,
              color: Theme.of(context).colorScheme.primary),
          title: const Text('Edit Profile'),
          trailing: const Icon(Icons.chevron_right),
          onTap: _editProfile,
        ),

        //Change Password - Not implemented
        ListTile(
          leading: Icon(Icons.lock_outline,
              color: Theme.of(context).colorScheme.primary),
          title: const Text('Change Password'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Change Password — not implemented.'),
              ),
            );
          },
        ),
      ],
    );
  }
}