class TopicListModel {
  final String topicTitle;
  final String moduleName;
  final String moduleType;
  final String? shortDescription;
  final String? description;
  final String? image;
  final String? url;
  final String? videoUrl;
  final String? thumbNail;
  final String? ebookUrl;

  TopicListModel( {
    required this.topicTitle,
    required this.moduleName,
    required this.moduleType,
    this.shortDescription,
    this.description,
    this.image,
    required this.url,
    this.videoUrl,
    this.thumbNail,
    this.ebookUrl,
  });

  factory TopicListModel.fromJson(Map<String, dynamic> json) {
    return TopicListModel(
      topicTitle: json['topic_title'] ?? 'N/A',
      moduleName: json['module_name'] ?? 'N/A',
      shortDescription: json['short_description'] ?? 'N/A',
      description: json['description'] ?? 'N/A',
      image: json['thumbnail'] ?? 'N/A',
      url: json['topic_uploads'],
      videoUrl: json['video_url'],
      thumbNail: json['thumbnail'],
      ebookUrl: json['ebook_url'] ?? '', moduleType: json['module_types'],
    );
  }
}
