/// Pure Dart utility for converting rupee amounts into English words.
class AmountToWords {
  const AmountToWords._();

  static const List<String> _ones = [
    '',
    'One',
    'Two',
    'Three',
    'Four',
    'Five',
    'Six',
    'Seven',
    'Eight',
    'Nine',
    'Ten',
    'Eleven',
    'Twelve',
    'Thirteen',
    'Fourteen',
    'Fifteen',
    'Sixteen',
    'Seventeen',
    'Eighteen',
    'Nineteen',
  ];

  static const List<String> _tens = [
    '',
    '',
    'Twenty',
    'Thirty',
    'Forty',
    'Fifty',
    'Sixty',
    'Seventy',
    'Eighty',
    'Ninety',
  ];

  /// Converts a rupee [amount] into English words (supports up to billions).
  static String convert(double amount) {
    if (!amount.isFinite || amount <= 0) {
      return 'Zero Rupees Only';
    }

    final totalCents = (amount * 100).round();
    final rupees = totalCents ~/ 100;
    final cents = totalCents % 100;

    if (cents > 0) {
      return '${_intToWords(rupees)} Rupees and ${_intToWords(cents)} Cents Only';
    }
    return '${_intToWords(rupees)} Rupees Only';
  }

  static String _intToWords(int number) {
    if (number == 0) return 'Zero';

    final parts = <String>[];
    var remaining = number;

    final billions = remaining ~/ 1000000000;
    if (billions > 0) {
      parts.add('${_convertUnderThousand(billions)} Billion');
      remaining %= 1000000000;
    }

    final millions = remaining ~/ 1000000;
    if (millions > 0) {
      parts.add('${_convertUnderThousand(millions)} Million');
      remaining %= 1000000;
    }

    final thousands = remaining ~/ 1000;
    if (thousands > 0) {
      parts.add('${_convertUnderThousand(thousands)} Thousand');
      remaining %= 1000;
    }

    if (remaining > 0) {
      parts.add(_convertUnderThousand(remaining));
    }

    return parts.join(' ');
  }

  static String _convertUnderThousand(int n) {
    if (n == 0) return '';
    if (n < 20) return _ones[n];
    if (n < 100) {
      final rem = n % 10;
      return '${_tens[n ~/ 10]}${rem > 0 ? ' ${_ones[rem]}' : ''}';
    }
    final rem = n % 100;
    return '${_ones[n ~/ 100]} Hundred${rem > 0 ? ' ${_convertUnderThousand(rem)}' : ''}';
  }
}
