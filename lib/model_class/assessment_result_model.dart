class QuizResultModel {
  final String percentage;
  final int marksScored;
  final int marksLost;
  final int totalQuestions;
  final String grade;
  final String status;
  final  int total_marks;


  QuizResultModel( {
    required this.percentage,
    required this.marksScored,
    required this.marksLost,
    required this.totalQuestions,
    required this.grade,
    required this.status,
    required this.total_marks,

  });

  factory QuizResultModel.fromJson(Map<String, dynamic> json) {
    return QuizResultModel(
      percentage: json['percentage'],
      marksScored: json['MarksScored'],
      marksLost: json['MarksLost'],
      totalQuestions: json['TotalQuestions'],
      grade: json['grade'],
      status: json['status'], total_marks: json['total_marks'],

    );
  }
}
