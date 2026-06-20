import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/apod_model.dart';

//APOD Controller - Handles all API calls to the NASA APOD endpoint.
class ApodController {
  //Base URL for the APOD API
  static const String _baseUrl = 'https://api.nasa.gov/planetary/apod';

  //Fetches the APOD data for a given date (or today if no date is provided).
  Future<ApodModel?> fetchApod({String? date}) async {
    try {
      //Load API key from .env file
      final String apiKey = dotenv.env['NASA_API_KEY'] ?? '';

      //Build query parameters
      final Map<String, String> params = {'api_key': apiKey};
      if (date != null) params['date'] = date;

      //Construct the full URI with query parameters
      final Uri uri = Uri.parse(_baseUrl).replace(queryParameters: params);
      
      //Make the HTTP GET request
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        //Parse the JSON response and return an ApodModel instance
        return ApodModel.fromJson(jsonDecode(response.body));
      } else {
        print('APOD API error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      //Handle any network or parsing errors
      print('APOD fetch failed: $e');
      return null;
    }
  }
}