import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import 'data/datasources/auth_local_datasource.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'data/datasources/banking_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/banking_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/banking_repository.dart';
import 'domain/usecases/get_accounts_usecase.dart';
import 'domain/usecases/get_transactions_usecase.dart';
import 'domain/usecases/login_usecase.dart';
import 'domain/usecases/logout_usecase.dart';
import 'domain/usecases/register_usecase.dart';
import 'domain/usecases/transfer_usecase.dart';

const String baseUrl = 'http://10.0.2.2:8080';

List<Provider> appProviders() {
  final dio = Dio();
  final storage = const FlutterSecureStorage();

  final localDatasource = AuthLocalDataSource(storage: storage);
  final authRemote = AuthRemoteDataSource(dio: dio, baseUrl: baseUrl);
  final bankingRemote = BankingRemoteDataSource(dio: dio, baseUrl: baseUrl);

  final authRepo = AuthRepositoryImpl(
    remote: authRemote,
    local: localDatasource,
  );
  final bankingRepo = BankingRepositoryImpl(remote: bankingRemote);

  return [
    Provider<AuthRepository>.value(value: authRepo),
    Provider<BankingRepository>.value(value: bankingRepo),
    Provider<LoginUseCase>(create: (_) => LoginUseCase(authRepo)),
    Provider<RegisterUseCase>(create: (_) => RegisterUseCase(authRepo)),
    Provider<LogoutUseCase>(create: (_) => LogoutUseCase(authRepo)),
    Provider<GetAccountsUseCase>(create: (_) => GetAccountsUseCase(bankingRepo)),
    Provider<GetTransactionsUseCase>(
      create: (_) => GetTransactionsUseCase(bankingRepo),
    ),
    Provider<TransferUseCase>(create: (_) => TransferUseCase(bankingRepo)),
  ];
}
