class Bankdata {
  final String code;
  final String name;
  final String branchCode;
  final String branchName;

  Bankdata({
    required this.code,
    required this.name,
    required this.branchCode,
    required this.branchName,
  });

  factory Bankdata.fromJson(Map<String, dynamic> json) {
    return Bankdata(
      code: json['code']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      branchCode: json['branch_code']?.toString() ?? '',
      branchName: json['branch_name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'branch_code': branchCode,
      'branch_name': branchName,
    };
  }
}
