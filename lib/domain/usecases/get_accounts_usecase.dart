import '../entities/account.dart';
import '../repositories/banking_repository.dart';

class GetAccountsUseCase {
  final BankingRepository repository;

  GetAccountsUseCase(this.repository);

  Future<List<Account>> call() => repository.getAccounts();
}
