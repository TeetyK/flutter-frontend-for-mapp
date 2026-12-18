class AccountModel {
  final String id;
  final String accountNumber;
  final String accountType;
  final double balance;
  final String currency;
  final bool isLocked;

  AccountModel({
    required this.id,
    required this.accountNumber,
    required this.accountType,
    required this.balance,
    this.currency = 'THB',
    this.isLocked = false,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) => AccountModel(
        id: json['id'] as String,
        accountNumber: json['account_number'] as String? ?? '',
        accountType: json['account_type'] as String? ?? 'savings',
        balance: (json['balance'] as num? ?? 0).toDouble(),
        currency: json['currency'] as String? ?? 'THB',
        isLocked: json['is_locked'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'account_number': accountNumber,
        'account_type': accountType,
        'balance': balance,
        'currency': currency,
        'is_locked': isLocked,
      };
}
