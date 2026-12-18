import '../entities/account.dart';
import '../entities/transaction.dart';

abstract class BankingRepository {
  Future<List<Account>> getAccounts();
  Future<List<Transaction>> getTransactions(String accountId);
  Future<bool> transfer({
    required String fromAccountId,
    required String toAccountNumber,
    required double amount,
    String? note,
  });
}
