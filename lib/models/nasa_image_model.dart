//NasaImageModel - Represents a single result from the NASA Image Library API.

class NasaImageModel {
  final String nasaId;
  final String title;
  final String description;
  final String mediaType; 
  final String previewUrl;
  final String date;

  NasaImageModel({
    required this.nasaId,
    required this.title,
    required this.description,
    required this.mediaType,
    required this.previewUrl,
    required this.date,
  });

  //Creates a [NasaImgeModel] from a JSON map returned by the NASA API. API returns data and links as separate arrays within each item.
  factory NasaImageModel.fromJson(Map<String, dynamic> json) {
    //Extract first element of the data array which contains media details
    final data = json['data'][0] as Map<String, dynamic>;
    final links = json['links'] as List<dynamic>?;

    //Preview URL is in the links array
    String preview = '';
    if (links != null && links.isNotEmpty) {
      preview = links[0]['href'] ?? '';
    }

    return NasaImageModel(
      nasaId: data['nasa_id'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      mediaType: data['media_type'] ?? 'image',
      previewUrl: preview,
      date: data['date_created'] ?? '',
    );
  }
}