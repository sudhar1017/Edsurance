class BotModel {
  final String title;
  final String description;
  BotModel({required this.title, required this.description});

  factory BotModel.fromJson(Map<String, dynamic> json) {
    return BotModel(title: json['title'], description: json['description']);
  }
}
