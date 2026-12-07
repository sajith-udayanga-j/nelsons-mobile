class Client {
  final String code;
  final String nic;
  final String name;
  final String address;

  Client({
    required this.code,
    required this.nic,
    required this.name,
    required this.address,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      code: json['code'],
      nic: json['nic'],
      name: json['name'],
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'nic': nic,
      'name': name,
      'address': address,
    };
  }
}
