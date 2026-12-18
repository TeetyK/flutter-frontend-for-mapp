import '../repositories/banking_repository.dart';

class TransferUseCase {
  final BankingRepository repository;

  TransferUseCase(this.repository);

  Future<bool> call({
    required String fromAccountId,
    required String toAccountNumber,
    required double amount,
    String? note,
  }) {
    return repository.transfer(
      fromAccountId: fromAccountId,
      toAccountNumber: toAccountNumber,
      amount: amount,
      note: note,
    );
  }
}
