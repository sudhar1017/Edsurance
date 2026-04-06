class QuizModel {
  final int id;
  final String Question;
  final List<dynamic> options;

  QuizModel({required this.id, required this.Question, required this.options});

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'],
      Question: json['question_text'],
      options: json['options'],
    );
  }
}
