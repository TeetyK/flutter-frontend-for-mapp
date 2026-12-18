import 'package:flutter/material.dart';

import '../../domain/entities/account.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/usecases/get_accounts_usecase.dart';
import '../../domain/usecases/get_transactions_usecase.dart';
import '../../domain/usecases/transfer_usecase.dart';

class BankingNotifier extends ChangeNotifier {
  final GetAccountsUseCase _getAccounts;
  final GetTransactionsUseCase _getTransactions;
  final TransferUseCase _transfer;

  List<Account> _accounts = [];
  List<Transaction> _transactions = [];
  bool _isLoading = false;

  BankingNotifier({
    required GetAccountsUseCase getAccounts,
    required GetTransactionsUseCase getTransactions,
    required TransferUseCase transfer,
  })  : _getAccounts = getAccounts,
        _getTransactions = getTransactions,
        _transfer = transfer;

  List<Account> get accounts => _accounts;
  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;

  Future<void> loadAccounts() async {
    _setLoading(true);
    try {
      _accounts = await _getAccounts();
      notifyListeners();
    } catch (_) {
      // ignore mock errors in preview
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadTransactions(String accountId) async {
    _setLoading(true);
    try {
      _transactions = await _getTransactions(accountId);
      notifyListeners();
    } catch (_) {} finally {
      _setLoading(false);
    }
  }

  Future<bool> transfer({
    required String fromAccountId,
    required String toAccountNumber,
    required double amount,
    String? note,
  }) async {
    _setLoading(true);
    try {
      final ok = await _transfer(
        fromAccountId: fromAccountId,
        toAccountNumber: toAccountNumber,
        amount: amount,
        note: note,
      );
      if (ok) await loadAccounts();
      return ok;
    } catch (_) {
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }
}
