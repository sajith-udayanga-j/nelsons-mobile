class ReturnReasonModel {
  final int id;
  final String code;
  final String description;

  ReturnReasonModel({
    required this.id,
    required this.code,
    required this.description,
  });

  factory ReturnReasonModel.fromJson(Map<String, dynamic> json) {
    return ReturnReasonModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      code: json['code']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'description': description,
    };
  }
}
