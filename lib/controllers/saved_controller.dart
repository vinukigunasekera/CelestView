import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

//SavedController - Handles saving and loading items locally.

//Uses path_provider to store saved items as a JSON file on the device. Items are saved per user using their email as a unique key.
class SavedController {
  //Returns local JSON file of current logged in user. Uses email as a unique filenam to seperate saved items per user
  Future<File> _getFile() async {
    final directory = await getApplicationDocumentsDirectory();
    final email = FirebaseAuth.instance.currentUser?.email ?? 'guest';
    //Replace specal characters in email to create a safe filename
    final safeEmail = email.replaceAll('@', '_').replaceAll('.', '_');
    return File('${directory.path}/saved_$safeEmail.json');
  }

  //Loads and return saved item for current user. Returns empty list if no saved items or error occurs. 
  Future<List<Map<String, String>>> getSaved() async {
    try {
      final file = await _getFile();
      //Return empty list if file doesn't exist
      if (!await file.exists()) return [];
      final content = await file.readAsString();
      final List<dynamic> data = jsonDecode(content);
      return data.map((item) => Map<String, String>.from(item)).toList();
    } catch (e) {
      print('Error loading saved items: $e');
      return [];
    }
  }

  /// Save a new item locally for the current user.
  Future<void> saveItem({
    required String title,
    required String imageUrl,
    required String type,
    String description = '',
  }) async {
    try {
      final items = await getSaved();
      //Check if item is already saved to prevent duplicates
      final alreadySaved = items.any((item) => item['title'] == title);
      if (alreadySaved) return;

      //Add the new item and write the updated list to the file
      items.add({
        'title': title,
        'imageUrl': imageUrl,
        'type': type,
        'description': description,
      });
      final file = await _getFile();
      await file.writeAsString(jsonEncode(items));
    } catch (e) {
      print('Error saving item: $e');
    }
  }

  //Removes a saved item by title from current user's saved list
  Future<void> removeItem(String title) async {
    try {
      final items = await getSaved();
      items.removeWhere((item) => item['title'] == title);
      final file = await _getFile();
      await file.writeAsString(jsonEncode(items));
    } catch (e) {
      print('Error removing item: $e');
    }
  }

  //Checks if an item with the given title is already saved for the current user. Returns true if saved, false otherwise.
  Future<bool> isSaved(String title) async {
    final items = await getSaved();
    return items.any((item) => item['title'] == title);
  }
}