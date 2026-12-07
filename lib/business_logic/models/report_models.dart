class SalesSummaryData {
  final String date;
  final double totalSales;
  final double totalCash;
  final double totalCredit;
  final double totalCheque;
  final int invoiceCount;
  final List<ProductSalesItem> topProducts;

  SalesSummaryData({
    required this.date,
    required this.totalSales,
    required this.totalCash,
    required this.totalCredit,
    required this.totalCheque,
    required this.invoiceCount,
    required this.topProducts,
  });
}

class ProductSalesItem {
  final String productName;
  final String productCode;
  final int quantitySold;
  final double totalAmount;

  ProductSalesItem({
    required this.productName,
    required this.productCode,
    required this.quantitySold,
    required this.totalAmount,
  });
}

class CollectionSummaryData {
  final String date;
  final double totalCollected;
  final double cashCollected;
  final double chequeCollected;
  final int receiptCount;
  final List<CustomerPaymentItem> topPayments;

  CollectionSummaryData({
    required this.date,
    required this.totalCollected,
    required this.cashCollected,
    required this.chequeCollected,
    required this.receiptCount,
    required this.topPayments,
  });
}

class CustomerPaymentItem {
  final String customerName;
  final String customerId;
  final double amountPaid;
  final String paymentType;

  CustomerPaymentItem({
    required this.customerName,
    required this.customerId,
    required this.amountPaid,
    required this.paymentType,
  });
}

class StockInHandData {
  final String productName;
  final String productCode;
  final int currentStock;
  final double unitPrice;
  final double stockValue;
  final String category;

  StockInHandData({
    required this.productName,
    required this.productCode,
    required this.currentStock,
    required this.unitPrice,
    required this.stockValue,
    required this.category,
  });
}

