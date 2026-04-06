class AssessmentModel {
  final int id;
  final String moduleName;
  final String title;
  final String description;
  final int question;
  final int totalMarks;
  final int duration;
  final List<dynamic> result;

  AssessmentModel({
    required this.id,
    required this.moduleName,
    required this.title,
    required this.description,
    required this.question,
    required this.totalMarks,
    required this.duration,
    required this.result,
  });

  factory AssessmentModel.fromJson(Map<String, dynamic> json) {
    return AssessmentModel(
      id: json['id'] ?? 0,
      moduleName: json['assessment_module_name'] ?? 'module',
      title: json['title'] ?? 'quiz',
      description: json['description'] ?? 'no description',
      question: json['questions_count'] ?? 0,
      totalMarks: json['total_marks'] ?? 0,
      duration: json['duration_minutes'] ?? 0,
      result: json['result'] ?? [],
    );
  }
}
