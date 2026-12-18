class MainCategory {
  final int id;
  final String code;
  final String description;
  final int? departmentId;

  const MainCategory({
    required this.id,
    required this.code,
    required this.description,
    this.departmentId,
  });

  factory MainCategory.fromJson(Map<String, dynamic> json) {
    return MainCategory(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      code: json['code']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      departmentId: json['department_id'] is int
          ? json['department_id'] as int
          : int.tryParse(json['department_id']?.toString() ?? ''),
    );
  }
}
