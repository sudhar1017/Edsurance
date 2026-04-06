class ComplementaryTopicModel {
  final String topicTitle;
  final String moduleName;
  final String moduleType;
  final String? shortDescription;
  final String? description;
  final String? image;
  final String? url;

  ComplementaryTopicModel(  {
    required this.topicTitle,
    required this.moduleName,
    required this.moduleType,
    this.shortDescription,
    this.description,
    this.image,
    this.url,
  });

  factory ComplementaryTopicModel.fromJson(Map<String, dynamic> json) {
    return ComplementaryTopicModel(
      topicTitle: json['title'] ?? 'N/A',
      moduleName: json['module_name'] ?? 'N/A',
      moduleType: json['module_type'] ?? 'N/A',
      shortDescription: json['short_description'] ?? 'N/A',
      description: json['description'] ?? 'N/A',
      image: json['thumbnail'] ,
      url: json['upload_file'],
    );
  }
}
