class NotificationModel {
  final int id;
  final String title;
  final String message;
  final String module_name;
  final String module_type;
  final String date;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.module_name,
    required this.module_type,
    required this.date,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      title: json['title'] ?? 'N/A',
      message: json['message'] ?? 'N/A',
      module_name: json['module_name'],
      module_type: json['module_type'],
      date: json['date'].split(' ')[0],
    );
  }
}
