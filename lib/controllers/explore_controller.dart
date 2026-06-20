import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/nasa_image_model.dart';

//ExploreController - Fetches images and videos from NASA Image Library.

//Note: NASA Image Library does NOT require an API key.
class ExploreController {

  //Base URL for NASA Image & Video Library API
  static const String _baseUrl = 'https://images-api.nasa.gov/search';

  //Fetch media items based on query and media type (image/video). Returns a list of NasaImageModel.
  Future<List<NasaImageModel>> fetchMedia({
    String query = 'space',
    String mediaType = 'image',
  }) async {
    try {
      //Build the URI with query parameters
      final Uri uri = Uri.parse(_baseUrl).replace(queryParameters: {
        'q': query,
        'media_type': mediaType,
      });

      //Make the HTTP GET request
      final response = await http.get(uri);
      print('Explore status: ${response.statusCode}');

      if (response.statusCode == 200) {
        //Parse the JSON response
        final body = jsonDecode(response.body);
        final items = body['collection']['items'] as List<dynamic>;

        //Filter out items with no links (no preview image)
        return items
            .where((item) =>
                item['links'] != null && (item['links'] as List).isNotEmpty)
            .map((item) => NasaImageModel.fromJson(item))
            .toList();
      } else {
        print('Explore API error: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      //Handles any network or parsing errors
      print('Explore fetch failed: $e');
      return [];
    }
  }
}