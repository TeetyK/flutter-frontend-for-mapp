import '../../../domain/entities/account.dart';
import '../../../domain/entities/transaction.dart';
import '../../../domain/repositories/banking_repository.dart';
import '../datasources/banking_remote_datasource.dart';

class BankingRepositoryImpl implements BankingRepository {
  final BankingRemoteDataSource remote;

  BankingRepositoryImpl({required this.remote});

  @override
  Future<List<Account>> getAccounts() async {
    // Mock: รอ backend Go พร้อมแล้วเปลี่ยนเป็น remote.getAccounts จริง
    await Future.delayed(const Duration(milliseconds: 800));

    return [
      Account(
        id: 'acc_1',
        accountNumber: '1234567890',
        accountType: 'savings',
        balance: 55000.00,
        currency: 'THB',
        isLocked: false,
      ),
      Account(
        id: 'acc_2',
        accountNumber: '0987654321',
        accountType: 'current',
        balance: 120000.50,
        currency: 'THB',
        isLocked: false,
      ),
    ];
  }

  @override
  Future<List<Transaction>> getTransactions(String accountId) async {
    await Future.delayed(const Duration(milliseconds: 600));

    return [
      Transaction(
        id: 'tx_1',
        accountId: 'acc_1',
        type: 'deposit',
        amount: 10000.00,
        status: 'completed',
        counterparty: 'ฝากเงินสด',
        note: 'เงินเดือนประจำเดือน',
        createdAt: DateTime(2026, 12, 15, 9, 30),
      ),
      Transaction(
        id: 'tx_2',
        accountId: 'acc_1',
        type: 'transfer',
        amount: -5000.00,
        status: 'completed',
        counterparty: '0987654321',
        note: 'โอนให้พ่อแม่',
        createdAt: DateTime(2026, 12, 14, 14, 20),
      ),
      Transaction(
        id: 'tx_3',
        accountId: 'acc_1',
        type: 'withdrawal',
        amount: -2000.00,
        status: 'completed',
        counterparty: 'ATM สาขาสีลม',
        note: 'ถอนเงินสด',
        createdAt: DateTime(2026, 12, 13, 10, 15),
      ),
      Transaction(
        id: 'tx_4',
        accountId: 'acc_1',
        type: 'deposit',
        amount: 3000.00,
        status: 'completed',
        counterparty: 'Mobile Banking',
        note: 'เติมเงินจากบัตรเครดิต',
        createdAt: DateTime(2026, 12, 12, 16, 45),
      ),
    ];
  }

  @override
  Future<bool> transfer({
    required String fromAccountId,
    required String toAccountNumber,
    required double amount,
    String? note,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    // Mock: สำเร็จเสมอ (ยกเว้นยอดเกิน)
    if (amount <= 0) return false;
    return true;
  }
}
