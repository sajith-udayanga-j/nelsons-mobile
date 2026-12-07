class Cluster {
  final String code;
  final String description;

  Cluster({
    required this.code,
    required this.description,
  });

  factory Cluster.fromJson(Map<String, dynamic> json) {
    return Cluster(
      code: json['code'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'description': description,
    };
  }
}
