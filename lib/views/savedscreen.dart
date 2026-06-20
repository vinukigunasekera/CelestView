import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/saved_controller.dart';

//Saved Screen - handles local storage
class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  //Controller to handle storage logic for saved items
  final SavedController _controller = SavedController();
  List<Map<String, String>> _savedItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    //Fetch saved items from controller when screen is initialized
    _loadSaved();
  }

  //Retrieves saved items and updates UI state
  Future<void> _loadSaved() async {
    final items = await _controller.getSaved();
    setState(() {
      _savedItems = items;
      _isLoading = false;
    });
  }

  //Removes specific item 
  Future<void> _removeItem(String title) async {
    await _controller.removeItem(title);
    setState(() {
      //Immediately update UI by removing item from list without refetching all items
      _savedItems.removeWhere((item) => item['title'] == title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _savedItems.isEmpty
              ? const SafeArea(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.bookmark_border,
                            size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No saved items yet.',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Save images from APOD or Explore\nand they will appear here.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                )
              : SafeArea(
                //Display saved items in two colums grids
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: _savedItems.length,
                    itemBuilder: (context, index) {
                      final item = _savedItems[index];
                      return GestureDetector(
                        onTap: () async {
                          // Open detail screen
                          final removed = await Navigator.push<bool>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => _SavedDetailScreen(
                                item: item,
                                onRemove: () => _removeItem(item['title'] ?? ''),
                              ),
                            ),
                          );
                          // Refresh list if item was removed
                          if (removed == true) {
                            _loadSaved();
                          }
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Thumbnail
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(10)),
                                  child: CachedNetworkImage(
                                    imageUrl: item['imageUrl'] ?? '',
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    placeholder: (_, __) => const Center(
                                        child: CircularProgressIndicator()),
                                    errorWidget: (_, __, ___) => const Center(
                                        child: Icon(Icons.broken_image,
                                            size: 40)),
                                  ),
                                ),
                              ),
                              // Title and type
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['title'] ?? '',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item['type'] ?? '',
                                      style: const TextStyle(
                                          color: Colors.grey, fontSize: 11),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}

///Detail screen shown when a saved item is tapped
class _SavedDetailScreen extends StatefulWidget {
  final Map<String, String> item;
  final VoidCallback onRemove;

  const _SavedDetailScreen({required this.item, required this.onRemove});

  @override
  State<_SavedDetailScreen> createState() => _SavedDetailScreenState();
}

class _SavedDetailScreenState extends State<_SavedDetailScreen> {

  @override
  Widget build(BuildContext context) {
    final description = widget.item['description'] ?? '';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item['title'] ?? ''),
        actions: [
          //Bookmark remove icon in app bar
          IconButton(
            icon: const Icon(Icons.bookmark, color: Colors.white),
            onPressed: () {
              widget.onRemove();
              Navigator.pop(context, true); // true = item was removed
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Removed from saved')),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Large image
              CachedNetworkImage(
                imageUrl: widget.item['imageUrl'] ?? '',
                width: double.infinity,
                height: 280,
                fit: BoxFit.cover,
                placeholder: (_, __) => const SizedBox(
                  height: 280,
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (_, __, ___) => const SizedBox(
                  height: 280,
                  child: Center(child: Icon(Icons.broken_image, size: 60)),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      widget.item['title'] ?? '',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),

                    // Type
                    Text(
                      widget.item['type'] ?? '',
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 13),
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 12),

                    // Description
                    if (description.isNotEmpty) ...[
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.6,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}