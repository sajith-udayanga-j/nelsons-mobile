import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';

class Receipt {
  final String id;
  final String customerName;
  final double amount;
  bool isPaid;

  Receipt({
    required this.id,
    required this.customerName,
    required this.amount,
    this.isPaid = false,
  });
}

class ReceiptScreen extends StatefulWidget {
  const ReceiptScreen({super.key});

  @override
  State<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends State<ReceiptScreen> {
  // Dummy data for receipts
  final List<Receipt> receipts = [
    Receipt(id: 'R001', customerName: 'Kasun Perera', amount: 15000.0),
    Receipt(id: 'R002', customerName: 'Nimal Silva', amount: 22000.0),
    Receipt(id: 'R003', customerName: 'Amali Fernando', amount: 8000.0),
  ];

  Receipt? selectedReceipt;

  void _showPaymentDialog(Receipt receipt) async {
    String? selectedMethod = AppConstants.paymentMethods.first;
    String? selectedBank;
    final amountController = TextEditingController(
      text: receipt.amount.toStringAsFixed(2),
    );
    final chequeNumberController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder:
              (context, setState) => AlertDialog(
                title: Text('Pay Receipt ${receipt.id}'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedMethod,
                      items:
                          AppConstants.paymentMethods
                              .map(
                                (m) =>
                                    DropdownMenuItem(value: m, child: Text(m)),
                              )
                              .toList(),
                      onChanged: (val) => setState(() => selectedMethod = val),
                      decoration: const InputDecoration(
                        labelText: 'Payment Method',
                      ),
                    ),
                    if (selectedMethod == 'Bank Transfer' ||
                        selectedMethod == 'Cheque')
                      DropdownButtonFormField<String>(
                        value: selectedBank,
                        items:
                            AppConstants.sriLankanBanks
                                .map(
                                  (b) => DropdownMenuItem(
                                    value: b,
                                    child: Text(b),
                                  ),
                                )
                                .toList(),
                        onChanged: (val) => setState(() => selectedBank = val),
                        decoration: const InputDecoration(labelText: 'Bank'),
                      ),
                    if (selectedMethod == 'Cheque')
                      TextFormField(
                        controller: chequeNumberController,
                        decoration: const InputDecoration(
                          labelText: 'Cheque Number',
                        ),
                      ),
                    TextFormField(
                      controller: amountController,
                      decoration: const InputDecoration(labelText: 'Amount'),
                      keyboardType: TextInputType.number,
                      enabled: false,
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Handle payment logic here
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Payment successful for ${receipt.id}'),
                        ),
                      );
                      setState(() {
                        receipt.isPaid = true;
                      });
                    },
                    child: const Text('Pay'),
                  ),
                ],
              ),
        );
      },
    );
  }

  void _printReceipt(Receipt receipt) {
    // Implement print logic here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Printing receipt ${receipt.id}...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Receipts')),
      body: ListView.builder(
        itemCount: receipts.length,
        itemBuilder: (context, index) {
          final receipt = receipts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text('Receipt #${receipt.id} - ${receipt.customerName}'),
              subtitle: Text(
                'Amount: Rs. ${receipt.amount.toStringAsFixed(2)}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.payment),
                    color: receipt.isPaid ? Colors.green : Colors.blue,
                    tooltip: receipt.isPaid ? 'Paid' : 'Pay',
                    onPressed:
                        receipt.isPaid
                            ? null
                            : () => _showPaymentDialog(receipt),
                  ),
                  IconButton(
                    icon: const Icon(Icons.print),
                    tooltip: 'Print Receipt',
                    onPressed: () => _printReceipt(receipt),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
