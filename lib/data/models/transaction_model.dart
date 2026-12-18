class TransactionModel {
  final String id;
  final String accountId;
  final String type;
  final double amount;
  final String currency;
  final String status;
  final DateTime createdAt;
  final String? counterparty;
  final String? note;

  TransactionModel({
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

  factory TransactionModel.fromJson(Map<String, dynamic> json) => TransactionModel(
        id: json['id'] as String,
        accountId: json['account_id'] as String? ?? '',
        type: json['type'] as String? ?? 'deposit',
        amount: (json['amount'] as num? ?? 0).toDouble(),
        currency: json['currency'] as String? ?? 'THB',
        status: json['status'] as String? ?? 'completed',
        createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
            DateTime.now(),
        counterparty: json['counterparty'] as String?,
        note: json['note'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'account_id': accountId,
        'type': type,
        'amount': amount,
        'currency': currency,
        'status': status,
        'created_at': createdAt.toIso8601String(),
        'counterparty': counterparty,
        'note': note,
      };
}
