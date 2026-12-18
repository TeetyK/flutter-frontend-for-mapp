import '../entities/transaction.dart';
import '../repositories/banking_repository.dart';

class GetTransactionsUseCase {
  final BankingRepository repository;

  GetTransactionsUseCase(this.repository);

  Future<List<Transaction>> call(String accountId) =>
      repository.getTransactions(accountId);
}
