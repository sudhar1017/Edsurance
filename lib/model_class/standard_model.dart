class StandardModel {
  final String std;

  StandardModel({required this.std});

  factory StandardModel.fromJson(Map<String, dynamic> json) {
    return StandardModel(std: json['name']);
  }
}
