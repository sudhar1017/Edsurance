class ModuleListModel {
  final String? moduleIcon;
  final String moduleType;
  final String moduleName;

  ModuleListModel({
    required this.moduleIcon,
    required this.moduleType,
    required this.moduleName,
  });

  factory ModuleListModel.fromJson(Map<String, dynamic> json) {
    return ModuleListModel(
      moduleIcon: json['app_thumbnail'],
      moduleType: json['module_types'] ?? 'moduleTypes',
      moduleName: json['module_name'],
    );
  }
}
