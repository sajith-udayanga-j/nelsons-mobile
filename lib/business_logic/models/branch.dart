class Branch {
  final String code;
  final String name;
  final String address;
  final String phoneNumber;

  Branch({
    required this.code,
    required this.name,
    required this.address,
    required this.phoneNumber,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      code: json['bc'],
      name: json['name'],
      address: json['address'],
      phoneNumber: json['tp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bc': code,
      'name': name,
      'address': address,
      'tp': phoneNumber,
    };
  }

}
