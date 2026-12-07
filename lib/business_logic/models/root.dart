class Root {
  final String code;
  final String description;

  Root({
    required this.code,
    required this.description,
  });

  factory Root.fromJson(Map<String, dynamic> json) {
    return Root(
      code: json['code']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'description': description,
    };
  }
}
