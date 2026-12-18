class RouteNames {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String customer = '/customer';
  static const String reports = '/reports';
  static const String receipt = '/receipt';
  static const String downloads = '/downloads';
  static const String customerReports = '/customer-reports';
  static const String activation = '/activation';
  static const String profile = '/profile';
  static const String dayEnd = '/day-end';
  static const String startNewDate = '/start-new-date';
  static const String sales = '/sales';
  static const String salesReturn = '/sales-return';
  static const String cart = '/cart';
  static const String addProducts = '/add-products';
  static const String payment = '/payment';
  static const String collection = '/collection';
  static const String receiptPayment = '/receipt-payment';
  static const String settings = '/settings';
  static const String help = '/help';
  static const String printHistory = '/print-history';
  static const String diagnosticLogs = '/diagnostic-logs';
  static const String addNewCustomer = '/add-new-customer';
  static const String customerBalances = '/customer-balances';
  static const String customerStatement = '/customer-statement';

  // Report routes
  static const String salesSummary = '/reports/sales-summary';
  static const String collectionSummary = '/reports/collection-summary';
  static const String stockInHand = '/reports/stock-in-hand';
  static const String reportView = '/reports/view';

  // Helper methods for report navigation
  static String reportViewWithType(String reportType) => '/reports/view?type=$reportType';

  // Helper method to build cart route with parameters
  static String cartWithParams(String customerId, String customerName) {
    return '$cart/$customerId?customerName=${Uri.encodeComponent(customerName)}';
  }

  // Helper method to build add products route with parameters
  static String addProductsWithParams(String customerId, String customerName) {
    return '$addProducts/$customerId?customerName=${Uri.encodeComponent(customerName)}';
  }

  // method for sales route with parameters
  static String salesWithParams(String customerId, String customerName) {
    return '$sales/$customerId?customerName=${Uri.encodeComponent(customerName)}';
  }

  // Payment route helper method
  static String paymentWithParams(String customerId, String customerName, double invoiceAmount) {
    return '$payment/$customerId?customerName=${Uri.encodeComponent(customerName)}&invoiceAmount=$invoiceAmount';
  }

  // NEW: Collection route helper method (if not already present)
  static String collectionWithParams(String customerId, String customerName) {
    return '/collection?customerId=${Uri.encodeComponent(customerId)}&customerName=${Uri.encodeComponent(customerName)}';
  }

  // NEW: Receipt payment route helper method
  static String receiptPaymentWithParams(String customerId, String customerName, double outstandingAmount, String mobRef) {
    return '$receiptPayment?customerId=${Uri.encodeComponent(customerId)}&customerName=${Uri.encodeComponent(customerName)}&outstandingAmount=$outstandingAmount&mobRef=${Uri.encodeComponent(mobRef)}';
  }

  // NEW: Customer statement route helper
  static String customerStatementWithParams(String customerId, String customerName) {
    return '$customerStatement?customerId=${Uri.encodeComponent(customerId)}&customerName=${Uri.encodeComponent(customerName)}';
  }
}