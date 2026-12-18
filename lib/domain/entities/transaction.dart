class Transaction {
  final String id;
  final String accountId;
  final String type; // deposit, withdrawal, transfer, payment
  final double amount;
  final String currency;
  final String status;
  final DateTime createdAt;
  final String? counterparty;
  final String? note;

  const Transaction({
    required this.id,
    required this.accountId,
    required this.type,
    required this.amount,
    this.currency = 'THB',
    this.status = 'completed',
    required this.createdAt,
    this.counterparty,
    this.note,
  });

  bool get isIncome => type == 'deposit' || type == 'transfer_in';

  String get typeLabel {
    switch (type) {
      case 'deposit': return 'ฝากเงิน';
      case 'withdrawal': return 'ถอนเงิน';
      case 'transfer': return 'โอนเงิน';
      case 'payment': return 'ชำระเงิน';
      default: return 'ธุรกรรม';
    }
  }
}
