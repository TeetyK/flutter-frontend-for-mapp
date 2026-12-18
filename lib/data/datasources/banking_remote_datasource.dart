import 'package:dio/dio.dart';

import '../models/account_model.dart';
import '../models/transaction_model.dart';

class BankingRemoteDataSource {
  final Dio dio;
  final String baseUrl;

  BankingRemoteDataSource({required this.dio, required this.baseUrl});

  void setAuthToken(String? token) {
    if (token != null && token.isNotEmpty) {
      dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      dio.options.headers.remove('Authorization');
    }
  }

  Future<List<AccountModel>> getAccounts(String token) async {
    setAuthToken(token);
    final res = await dio.get('/api/v1/accounts');
    final list = res.data as List<dynamic>;
    return list.map((e) => AccountModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<TransactionModel>> getTransactions(
    String accountId,
    String token,
  ) async {
    setAuthToken(token);
    final res = await dio.get('/api/v1/accounts/$accountId/transactions');
    final list = res.data as List<dynamic>;
    return list.map((e) => TransactionModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Map<String, dynamic>> transfer({
    required String token,
    required String fromAccountId,
    required String toAccountNumber,
    required double amount,
    String? note,
  }) async {
    setAuthToken(token);
    final res = await dio.post('/api/v1/transfers', data: {
      'from_account_id': fromAccountId,
      'to_account_number': toAccountNumber,
      'amount': amount,
      'note': note,
    });
    return res.data as Map<String, dynamic>;
  }
}
