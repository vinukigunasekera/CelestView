import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/explore_controller.dart';
import '../controllers/saved_controller.dart';
import '../models/nasa_image_model.dart';

//Explore Screen - Displays NASA Images and Videos from the Library
class ExploreScreen extends StatelessWidget {
  final String? initialQuery;
  const ExploreScreen({super.key, this.initialQuery});

  @override
  Widget build(BuildContext context) {
    return _ExploreContent(initialQuery: initialQuery);
  }
}

//Internal stateful widget that handles detching and displaying NASA media
class _ExploreContent extends StatefulWidget {
  final String? initialQuery;
  const _ExploreContent({this.initialQuery});

  @override
  State<_ExploreContent> createState() => _ExploreContentState();
}

class _ExploreContentState extends State<_ExploreContent> {
  final ExploreController _controller = ExploreController();
  final SavedController _savedController = SavedController();

  List<NasaImageModel> _results = [];
  bool _isLoading = true;
  bool _showImages = true;

  @override
  void initState() {
    super.initState();
    //Load media on screen open using initial query or default to space
    _fetchMedia(query: widget.initialQuery ?? 'space');
  }

  //Fetched media from NASA - uses currernt toggle state to determine whether to fetch images or videos
  Future<void> _fetchMedia({String query = 'space'}) async {
    setState(() => _isLoading = true);
    final results = await _controller.fetchMedia(
      query: query,
      mediaType: _showImages ? 'image' : 'video',
    );
    setState(() {
      _isLoading = false;
      _results = results;
    });
  } 

  //Opens full NASA page for given media item in the enternal browser
  Future<void> _launchUrl(String nasaId) async {
    final String url = 'https://images.nasa.gov/details/$nasaId';
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image / Video toggle
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('Images'),
                selected: _showImages,
                onSelected: (_) {
                  setState(() => _showImages = true);
                  _fetchMedia();
                },
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Videos'),
                selected: !_showImages,
                onSelected: (_) {
                  setState(() => _showImages = false);
                  _fetchMedia();
                },
              ),
            ],
          ),
        ),

        // Scrollable list of media results
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _results.isEmpty
                  ? const Center(child: Text('No results found.'))
                  : ListView.builder(
                      itemCount: _results.length,
                      itemBuilder: (context, index) => _ExploreCard(
                        item: _results[index],
                        savedController: _savedController,
                        onTap: () => _launchUrl(_results[index].nasaId),
                      ),
                    ),
        ),
      ],
    );
  }
}

/// Explore Card - Displays a single NASA media item as a card. Seperate StatefulWidget so the save state.
class _ExploreCard extends StatefulWidget {
  final NasaImageModel item;
  final SavedController savedController;
  final VoidCallback onTap;

  const _ExploreCard({
    required this.item,
    required this.savedController,
    required this.onTap,
  });

  @override
  State<_ExploreCard> createState() => _ExploreCardState();
}

class _ExploreCardState extends State<_ExploreCard> {
  bool _isSaved = false;  //Tracks whether this item is saved

  @override
  void initState() {
    super.initState();
    //Checks if this item si already saved when the card loads
    _checkSaved();
  }

  //Checks whether the current item is already saved locally
  Future<void> _checkSaved() async {
    final saved = await widget.savedController.isSaved(widget.item.title);
    setState(() => _isSaved = saved);
  }

  //Toggles the saved state of current item
  Future<void> _toggleSave() async {
    if (_isSaved) {
      //Remove item from saved
      await widget.savedController.removeItem(widget.item.title);
      setState(() => _isSaved = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Removed from saved')));
    } else {
      //Save item to saved
      await widget.savedController.saveItem(
        title: widget.item.title,
        imageUrl: widget.item.previewUrl,
        type: 'Explore',
        description: widget.item.description,
      );
      setState(() => _isSaved = true);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Saved!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail - tap opens NASA page
            GestureDetector(
              onTap: widget.onTap,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(10)),
                child: CachedNetworkImage(
                  imageUrl: widget.item.previewUrl,
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const SizedBox(
                    height: 160,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => const SizedBox(
                    height: 160,
                    child: Center(child: Icon(Icons.broken_image, size: 48)),
                  ),
                ),
              ),
            ),
        
            // Title, description, read more, save button
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    widget.item.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
        
                  // Description - 3 lines max
                  Text(
                    widget.item.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
        
                  // Save button
                  ElevatedButton.icon(
                    onPressed: _toggleSave,
                    icon: Icon(
                        _isSaved ? Icons.bookmark : Icons.bookmark_border),
                    label: Text(_isSaved ? 'Saved' : 'Save'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}