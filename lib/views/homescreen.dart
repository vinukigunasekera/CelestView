import 'package:flutter/material.dart';
import 'package:g21328042_celestviewapp/views/apodscreen.dart';
import 'package:g21328042_celestviewapp/views/explorescreen.dart';
import 'package:g21328042_celestviewapp/views/profilescreen.dart';
import 'package:g21328042_celestviewapp/views/savedscreen.dart';
import 'package:g21328042_celestviewapp/views/settingsscreen.dart';
import 'package:g21328042_celestviewapp/views/startscreen.dart';
import 'package:g21328042_celestviewapp/views/helpscreen.dart';
import 'package:g21328042_celestviewapp/views/aboutusscreen.dart';
import 'package:g21328042_celestviewapp/views/privacyscreen.dart';
import '../controllers/auth_controller.dart';

//HomeScreen - Main Sceen managing main layout of the application
class HomeScreen extends StatefulWidget {
  final Function(bool) onToggleDarkMode;
  final bool darkMode;

  const HomeScreen({
    super.key,
    required this.onToggleDarkMode,
    required this.darkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //Tracks currently selected bottom navigation tab
  int _selectedIndex = 0;

  //Return list of screen for navigation tab
  List<Widget> get _screens => [
    const _HomeTab(), //index 0 - home
    const ExploreScreen(), //index 1 - explore
    ProfileScreen(), //index 2 - Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      drawer: _buildDrawer(context),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  //Builds the AppBar with hamburger menu, app name and notification bell
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Builder(
        builder: (ctx) => IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      title: const Text('CelestView'),
      centerTitle: true,
      actions: [
        //Notifications not implemented, show snackbar on tap
        IconButton(
          icon: const Icon(Icons.notifications_outlined),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Notification — not implemented.'),
              ),
            );
          },
        ),
      ],
    );
  }

  //Builds the hamburger side drawer with navigation options
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          //Drawer header with app logo and name
          DrawerHeader(
            margin: EdgeInsets.zero,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            decoration: BoxDecoration(
              color: Theme.of(context).appBarTheme.backgroundColor,
            ),
            child: Row(
              children: [
                Image.asset('images/Celest_View_logo.png', width: 80, height: 80),
                const SizedBox(width: 3),
                const Text(
                  'CelestView',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          //Settings
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    onToggleDarkMode: widget.onToggleDarkMode,
                    darkMode: widget.darkMode,
                  ),
                ),
              );
            },
          ),
          //Saved
          ListTile(
            leading: const Icon(Icons.bookmark),
            title: const Text('Saved'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SavedScreen()),
              );
            },
          ),
          //Help Center
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Help Center'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HelpScreen()),
              );
            },
          ),
          //Privacy
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacy & Policies'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrivacyScreen()),
              );
            },
          ),
          //About Us
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About Us'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
          //Logout option
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Log Out', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => StartScreen(
                    onToggleDarkMode: widget.onToggleDarkMode,
                    darkMode: widget.darkMode,
                  ),
                ),
                (_) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

//Home tab - content displayed in Home
class _HomeTab extends StatelessWidget {
  const _HomeTab();

  //Space theed quote displayed on home screen
  static const String _quote =
      '"The universe is under no obligation to make sense to you."\n— Neil deGrasse Tyson';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // Get username from Firebase
    final String username = AuthController().getUsername();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo & Quote
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            color: Theme.of(context).colorScheme.surface,
            child: Row(
              children: [
                Image.asset(
                  'images/Celest_View_logo.png',
                  width: 75,
                  height: 75,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    _quote,
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: isDark ? Colors.white60 : Colors.grey.shade600,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Personalised welcome message
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Welcome back, $username! 👋',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // APOD card that navigates full APOD screen when tapped
          _sectionHeader(context, "Today's Highlight"),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _ApodCard(),
          ),
          const SizedBox(height: 24),

          //NASA stat cards
          _sectionHeader(context, 'NASA at a Glance'),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _StatBox(
                  context: context,
                  value: '400K+',
                  label: 'Images',
                  icon: Icons.image_outlined,
                ),
                const SizedBox(width: 10),
                _StatBox(
                  context: context,
                  value: 'Daily',
                  label: 'Updates',
                  icon: Icons.update,
                ),
                const SizedBox(width: 10),
                _StatBox(
                  context: context,
                  value: 'Free',
                  label: 'To Use',
                  icon: Icons.lock_open_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Quick Access
          _sectionHeader(context, 'Quick Access'),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _QuickLink(
                  icon: Icons.explore,
                  label: 'Explore',
                  onTap: () {
                    final homeState = context
                        .findAncestorStateOfType<_HomeScreenState>();
                    homeState?.setState(() => homeState._selectedIndex = 1);
                  },
                ),
                _QuickLink(
                  icon: Icons.bookmark,
                  label: 'Saved',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SavedScreen()),
                  ),
                ),
                _QuickLink(
                  icon: Icons.person,
                  label: 'Profile',
                  onTap: () {
                    final homeState = context
                        .findAncestorStateOfType<_HomeScreenState>();
                    homeState?.setState(() => homeState._selectedIndex = 2);
                  },
                ),
                _QuickLink(
                  icon: Icons.settings,
                  label: 'Settings',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SettingsScreen(
                        onToggleDarkMode: (val) {},
                        darkMode:
                            Theme.of(context).brightness == Brightness.dark,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  //Builds a bold section header with primary color
  Widget _sectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

/// Quick link icon button
class _QuickLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          //Circular icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 24,
            ),
          ),
          const SizedBox(height: 6),
          //Label below icon
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Small stat box widget
class _StatBox extends StatelessWidget {
  final BuildContext context;
  final String value;
  final String label;
  final IconData icon;

  const _StatBox({
    required this.context,
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
          ),
        ),
        child: Column(
          children: [
            Icon(icon,
                color: Theme.of(context).colorScheme.primary, size: 22),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? Colors.white60 : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// APOD card - tappable card that navigates to APOD screen.
class _ApodCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      //Navigates to full APOD screen when tapped
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ApodScreen()),
      ),
      child: Card(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Astronomy Picture of the Day',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    //Todays date formatted as Day Month year
                    Text(
                      'Today: ${DateTime.now().day} ${_monthName(DateTime.now().month)} ${DateTime.now().year}',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Tap to view today\'s NASA image',
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
              //Chevron arrow indicating card is tappable
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  //Converts month number to its abbreiviated name
  String _monthName(int month) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month];
  }
}