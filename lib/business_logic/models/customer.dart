class CustomerModel {
  final String code;
  final String nic;
  final String taxRegNo;
  final bool isTax;
  final String name;
  final String address;
  final String telephone;
  final bool isMobileCustomer;

  CustomerModel({
    required this.code,
    required this.nic,
    required this.taxRegNo,
    required this.isTax,
    required this.name,
    required this.address,
    required this.telephone,
    required this.isMobileCustomer,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    bool parseBool(dynamic value) {
      if (value is bool) return value;
      if (value is int) return value != 0;
      if (value is String) return value == "1";
      return false;
    }

    return CustomerModel(
      code: json['code']?.toString() ?? '',
      nic: json['nic']?.toString() ?? '',
      taxRegNo: json['tax_reg_no']?.toString() ?? '',
      isTax: parseBool(json['is_tax']),
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      telephone: json['telephone']?.toString() ?? '',
      isMobileCustomer: parseBool(
        json['is_mobile_customer'] ?? json['is_mobile_cus'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'nic': nic,
      'tax_reg_no': taxRegNo,
      'is_tax': isTax,
      'name': name,
      'address': address,
      'telephone': telephone,
      'is_mobile_cus': isMobileCustomer,
    };
  }
}
