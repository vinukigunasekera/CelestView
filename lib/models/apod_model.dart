//ApodModel - Represents the data returned from the NASA APOD API.

class ApodModel {
  final String title;
  final String date;
  final String explanation;
  final String url;       
  final String mediaType;

  ApodModel({
    required this.title,
    required this.date,
    required this.explanation,
    required this.url,
    required this.mediaType,
  });

  //Created an [ApodModel] from a JSON map returned by NASA APOD API. Provides default empty values to handle missing fields
  factory ApodModel.fromJson(Map<String, dynamic> json) {
    return ApodModel(
      title: json['title'] ?? '',
      date: json['date'] ?? '',
      explanation: json['explanation'] ?? '',
      url: json['url'] ?? '',
      mediaType: json['media_type'] ?? 'image',
    );
  }
}