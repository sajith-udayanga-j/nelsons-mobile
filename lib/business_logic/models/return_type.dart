class ReturnTypeModel {
  final int id;
  final String code;
  final String displayName;
  final String description;
  final bool isActive;
  final DateTime createdAt;

  ReturnTypeModel({
    required this.id,
    required this.code,
    required this.displayName,
    required this.description,
    required this.isActive,
    required this.createdAt,
  });

  // Default return types for the app (always available)
  static List<ReturnTypeModel> get defaultTypes => [
    ReturnTypeModel(
      id: 1,
      code: 'DAMAGED',
      displayName: 'Damaged/Expired',
      description: 'Products that are damaged or expired',
      isActive: true,
      createdAt: DateTime.now(),
    ),
    ReturnTypeModel(
      id: 2,
      code: 'MARKET',
      displayName: 'Market Return',
      description: 'Products returned from market/customer',
      isActive: true,
      createdAt: DateTime.now(),
    ),
    ReturnTypeModel(
      id: 3,
      code: 'SHORT_EXPIRED',
      displayName: 'Short Expired',
      description: 'Products nearing expiry date',
      isActive: true,
      createdAt: DateTime.now(),
    ),
  ];

  // Helper methods
  static ReturnTypeModel? getByCode(String code) {
    try {
      return defaultTypes.firstWhere((type) => type.code == code);
    } catch (e) {
      return null;
    }
  }

  static ReturnTypeModel? getByDisplayName(String displayName) {
    try {
      return defaultTypes.firstWhere((type) => type.displayName == displayName);
    } catch (e) {
      return null;
    }
  }

  static ReturnTypeModel get defaultReturnType => defaultTypes.first;
}