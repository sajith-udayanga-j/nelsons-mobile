class AppConstants {
  static const List<String> sriLankanBanks = [
    'Bank of Ceylon',
    'People\'s Bank',
    'Commercial Bank',
    'Hatton National Bank',
    'Sampath Bank',
    'Seylan Bank',
    'Nations Trust Bank',
    'DFCC Bank',
    'Union Bank',
    'Pan Asia Bank',
    'NDB Bank',
    'Amana Bank',
    'Cargills Bank',
    'HSBC Sri Lanka',
    'Standard Chartered Sri Lanka',
  ];

  static const List<String> paymentMethods = [
    'Cash',
    'Bank Transfer',
    'Cheque',
  ];
}

enum ReturnType {
  damaged('Damaged/Expired', 'Products that are damaged or expired'),
  market('Market Return', 'Products returned from market/customer'),
  shortExpired('Short Expired', 'Products nearing expiry date');

  const ReturnType(this.displayName, this.description);
  
  final String displayName;
  final String description;
}

enum PaymentType {
  invoice,
  receipt,
}

enum ReportType {
  salesSummary,
  collectionSummary,
  stockInHand,
}

enum PaymentFilter {
  pending,
  all,
  paid,
  notPaid,
  partiallyPaid,
}

enum VisitReason {
  shopClosed('Shop Closed'),
  noOwners('No Owners'),
  enoughStock('Enough Stock'),
  other('Other');

  const VisitReason(this.displayName);
  final String displayName;
}
