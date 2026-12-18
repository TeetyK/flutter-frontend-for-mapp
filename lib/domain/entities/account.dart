class Account {
  final String id;
  final String accountNumber;
  final String accountType; // savings, current, fixed
  final double balance;
  final String currency;
  final bool isLocked;

  const Account({
    required this.id,
    required this.accountNumber,
    required this.accountType,
    required this.balance,
    this.currency = 'THB',
    this.isLocked = false,
  });

  String get typeLabel {
    switch (accountType) {
      case 'savings': return 'บัญชีออมทรัพย์';
      case 'current': return 'บัญชีกระแสรายวัน';
      case 'fixed': return 'บัญชีเงินฝากประจำ';
      default: return 'บัญชี';
    }
  }

  Account copyWith({
    String? id,
    String? accountNumber,
    String? accountType,
    double? balance,
    String? currency,
    bool? isLocked,
  }) {
    return Account(
      id: id ?? this.id,
      accountNumber: accountNumber ?? this.accountNumber,
      accountType: accountType ?? this.accountType,
      balance: balance ?? this.balance,
      currency: currency ?? this.currency,
      isLocked: isLocked ?? this.isLocked,
    );
  }
}
