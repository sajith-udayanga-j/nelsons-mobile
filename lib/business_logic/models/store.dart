class Store {
  final String code;
  final String description;

  Store({
    required this.code,
    required this.description,
  });

  factory Store.fromJson(Map<String, dynamic> json) {
    return Store(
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
