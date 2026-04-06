class VideoModel {
  final String videoName;
  final String videoUrl;

  VideoModel({required this.videoName, required this.videoUrl});

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(videoName: json['videoName'], videoUrl: json['videoUrl']);
  }
}
