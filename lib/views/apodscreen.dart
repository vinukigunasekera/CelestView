import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:table_calendar/table_calendar.dart';
import '../controllers/apod_controller.dart';
import '../controllers/saved_controller.dart';
import '../models/apod_model.dart';

// APOD Screen - Displays NASA Astronomy Picture of the Day
class ApodScreen extends StatefulWidget {
  const ApodScreen({super.key});

  @override
  State<ApodScreen> createState() => _ApodScreenState();
}

class _ApodScreenState extends State<ApodScreen> {
  final ApodController _controller = ApodController();
  final SavedController _savedController = SavedController();

  ApodModel? _apod;
  bool _isLoading = true;
  String? _error;
  bool _isSaved = false;

  DateTime _selectedDate = DateTime.now();
  bool _showCalendar = false;

  @override
  void initState() {
    super.initState();
    _fetchApod();
  }

  //Fetches APOD data from the API - If [date] is provided fetches that date, otherwise fetches current date
  Future<void> _fetchApod({String? date}) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final result = await _controller.fetchApod(date: date);

    if (result != null) {
      //Check if this APOD is already saved
      final saved = await _savedController.isSaved(result.title);
      setState(() {
        _isLoading = false;
        _apod = result;
        _isSaved = saved;
      });
    } else {
      setState(() {
        _isLoading = false;
        _error = 'Failed to load. Please try again.';
      });
    }
  }

  //Handles date selection from calendar
  void _onDateSelected(DateTime date) {
    final DateTime today = DateTime.now();
    final DateTime todayOnly = DateTime(today.year, today.month, today.day);
    final DateTime selectedOnly = DateTime(date.year, date.month, date.day);

    //Show error for future dates
    if (selectedOnly.isAfter(todayOnly)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid selection. Future dates are not available.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _selectedDate = date;
      _showCalendar = false; //Hide calendar after date is selected
    });

    final String dateStr =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    _fetchApod(date: dateStr);
  }

  //Opens the video URL in the browser
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('images/Celest_View_logo.png', width: 28, height: 28),
            const SizedBox(width: 8),
            const Text('CelestView'),
          ],
        ),
        centerTitle: true,
        actions: [
          //Calendar toggle button in AppBar
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () =>
                setState(() => _showCalendar = !_showCalendar),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            //Calendar sits above content so it's always accessible even on error
            if (_showCalendar) _buildCalendar(),

            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                      ? const Center(
                          child: Text(
                            'Failed to load. Please try again.',
                            style: TextStyle(color: Colors.red),
                          ),
                        )
                      : _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  //Builds the table_calendar widget
  Widget _buildCalendar() {
    final DateTime today = DateTime.now();

    return Container(
      color: Theme.of(context).colorScheme.surface,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: TableCalendar(
        firstDay: DateTime(1995, 6, 16), //NASA APOD started June 16 1995
        lastDay: DateTime(today.year + 1, today.month, today.day),
        focusedDay: _selectedDate,
        selectedDayPredicate: (day) => isSameDay(_selectedDate, day),
        onDaySelected: (selectedDay, focusedDay) {
          _onDateSelected(selectedDay);
        },
        calendarFormat: CalendarFormat.month,
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
        ),
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
          ),
          //Future dates shown in grey but still tappable - error shown on tap
          disabledTextStyle: const TextStyle(color: Colors.grey),
        ),
      ),
    );
  }

  //Builds main APOD content
  Widget _buildContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Show Image or video
          _apod!.mediaType == 'image'
              ? CachedNetworkImage(
                  imageUrl: _apod!.url,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const SizedBox(
                    height: 250,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => const SizedBox(
                    height: 250,
                    child: Center(
                        child: Icon(Icons.broken_image, size: 60)),
                  ),
                )
              //Video content - show icon, message and clickable link
              : Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  color: Theme.of(context).colorScheme.surface,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.videocam, size: 60),
                      const SizedBox(height: 8),
                      const Text('Video content - tap link to view'),
                      const SizedBox(height: 12),
                      //Tappable URL that opens in external browser
                      GestureDetector(
                        onTap: () => _launchUrl(_apod!.url),
                        child: Text(
                          _apod!.url,
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),

          // Title, date, description and save button
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _apod!.title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  _apod!.date,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Text(
                  _apod!.explanation,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 16),
                // Save/ Unsave button
                ElevatedButton.icon(
                  onPressed: () async {
                    if (_isSaved) {
                      //Remove from saved
                      await _savedController.removeItem(_apod!.title);
                      setState(() => _isSaved = false);
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Removed from saved')),
                      );
                    } else {
                      //Save item with description for offline viewing
                      await _savedController.saveItem(
                        title: _apod!.title,
                        imageUrl: _apod!.url,
                        type: 'APOD',
                        description: _apod!.explanation,
                      );
                      setState(() => _isSaved = true);
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Saved!')),
                      );
                    }
                  },
                  icon: Icon(_isSaved ? Icons.bookmark : Icons.bookmark_border),
                  label: Text(_isSaved ? 'Saved' : 'Save'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}