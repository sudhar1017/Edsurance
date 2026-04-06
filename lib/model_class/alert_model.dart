class AlertModel {
  final String jobTitle;
  final String jobStartDate;
  final String jobEndDate;
  final String jobUrl;

  AlertModel({
    required this.jobTitle,
    required this.jobStartDate,
    required this.jobEndDate,
    required this.jobUrl,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      jobTitle: json['job_title'],
      jobStartDate: json['job_start_date'],
      jobEndDate: json['job_end_date'],
      jobUrl: json['job_url'],
    );
  }
}
