import 'package:flutter_test/flutter_test.dart';
import 'package:g21328042_celestviewapp/models/apod_model.dart';
import 'package:g21328042_celestviewapp/models/nasa_image_model.dart';

void main() {

  // ── ApodModel Unit Tests ──────────────────────────────────────────
  group('ApodModel', () {
    test('Parses JSON correctly', () {
      final json = {
        'title': 'A Beautiful Nebula',
        'date': '2026-03-22',
        'explanation': 'This is a test explanation.',
        'url': 'https://apod.nasa.gov/apod/image/test.jpg',
        'media_type': 'image',
      };

      final model = ApodModel.fromJson(json);

      expect(model.title, 'A Beautiful Nebula');
      expect(model.date, '2026-03-22');
      expect(model.explanation, 'This is a test explanation.');
      expect(model.url, 'https://apod.nasa.gov/apod/image/test.jpg');
      expect(model.mediaType, 'image');
    });

    test('Uses default values when fields are missing', () {
      final model = ApodModel.fromJson({});

      expect(model.title, '');
      expect(model.date, '');
      expect(model.explanation, '');
      expect(model.url, '');
      expect(model.mediaType, 'image');
    });

    test('Handles video media type correctly', () {
      final json = {
        'title': 'A Space Video',
        'date': '2026-03-22',
        'explanation': 'A video explanation.',
        'url': 'https://youtube.com/watch?v=test',
        'media_type': 'video',
      };

      final model = ApodModel.fromJson(json);
      expect(model.mediaType, 'video');
    });
  });

  // ── NasaImageModel Unit Tests ─────────────────────────────────────
  group('NasaImageModel', () {
    test('Parses JSON correctly', () {
      final json = {
        'data': [
          {
            'nasa_id': 'NASA123',
            'title': 'Mars Surface',
            'description': 'A photo of the Mars surface.',
            'media_type': 'image',
            'date_created': '2026-01-01',
          }
        ],
        'links': [
          {'href': 'https://images.nasa.gov/preview/test.jpg'}
        ],
      };

      final model = NasaImageModel.fromJson(json);

      expect(model.nasaId, 'NASA123');
      expect(model.title, 'Mars Surface');
      expect(model.description, 'A photo of the Mars surface.');
      expect(model.mediaType, 'image');
      expect(model.previewUrl, 'https://images.nasa.gov/preview/test.jpg');
      expect(model.date, '2026-01-01');
    });

    test('Uses default values when fields are missing', () {
      final json = {
        'data': [
          {
            'nasa_id': '',
            'title': '',
            'description': '',
            'media_type': '',
            'date_created': '',
          }
        ],
        'links': [],
      };

      final model = NasaImageModel.fromJson(json);

      expect(model.nasaId, '');
      expect(model.title, '');
      expect(model.description, '');
      expect(model.previewUrl, '');
      expect(model.date, '');
    });

    test('Handles missing links gracefully', () {
      final json = {
        'data': [
          {
            'nasa_id': 'NASA456',
            'title': 'Jupiter',
            'description': 'A photo of Jupiter.',
            'media_type': 'image',
            'date_created': '2026-02-01',
          }
        ],
        'links': null,
      };

      final model = NasaImageModel.fromJson(json);
      expect(model.previewUrl, '');
    });
  });

}