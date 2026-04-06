class ComplementaryListModel {
  final String? moduleIcon;
  final String moduleType;
  final String moduleName;

  ComplementaryListModel({
    required this.moduleIcon,
    required this.moduleType,
    required this.moduleName,
  });

  factory ComplementaryListModel.fromJson(Map<String, dynamic> json) {
    return ComplementaryListModel(
      moduleIcon: json['app_thumbnail'],
      moduleType: json['module_type'] ?? 'N/A',
      moduleName: json['module_name'],
    );
  }
}
