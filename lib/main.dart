import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import 'application/auth_notifier.dart';
import 'application/banking_notifier.dart';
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
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/register_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/transactions_screen.dart';
import 'presentation/screens/transfer_screen.dart';
import 'presentation/screens/profile_screen.dart';
import 'presentation/theme/app_theme.dart';

const String baseUrl = 'http://10.0.2.2:8080';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ---- สร้าง dependencies ภายนอก MultiProvider ก่อน ----
    final dio = Dio();
    final storage = const FlutterSecureStorage();

    final localDatasource = AuthLocalDataSource(storage: storage);
    final authRemote = AuthRemoteDataSource(dio: dio, baseUrl: baseUrl);
    final bankingRemote = BankingRemoteDataSource(dio: dio, baseUrl: baseUrl);

    final authRepository = AuthRepositoryImpl(
      remote: authRemote,
      local: localDatasource,
    );
    final bankingRepository = BankingRepositoryImpl(remote: bankingRemote);

    final loginUseCase = LoginUseCase(authRepository);
    final registerUseCase = RegisterUseCase(authRepository);
    final logoutUseCase = LogoutUseCase(authRepository);
    final getAccountsUseCase = GetAccountsUseCase(bankingRepository);
    final getTransactionsUseCase = GetTransactionsUseCase(bankingRepository);
    final transferUseCase = TransferUseCase(bankingRepository);

    return MultiProvider(
      providers: [
        Provider<AuthRepository>.value(value: authRepository),
        Provider<BankingRepository>.value(value: bankingRepository),
        Provider<LoginUseCase>.value(value: loginUseCase),
        Provider<RegisterUseCase>.value(value: registerUseCase),
        Provider<LogoutUseCase>.value(value: logoutUseCase),
        Provider<GetAccountsUseCase>.value(value: getAccountsUseCase),
        Provider<GetTransactionsUseCase>.value(value: getTransactionsUseCase),
        Provider<TransferUseCase>.value(value: transferUseCase),
        ChangeNotifierProvider(
          create: (_) => AuthNotifier(
            repository: authRepository,
            login: loginUseCase,
            register: registerUseCase,
            logout: logoutUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => BankingNotifier(
            getAccounts: getAccountsUseCase,
            getTransactions: getTransactionsUseCase,
            transfer: transferUseCase,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Mobile Banking',
        theme: AppTheme.lightTheme(),
        debugShowCheckedModeBanner: false,
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginScreen(),
          '/register': (_) => const RegisterScreen(),
          '/home': (_) => const HomeScreen(),
          '/transactions': (_) => const TransactionsScreen(),
          '/transfer': (_) => const TransferScreen(),
          '/profile': (_) => const ProfileScreen(),
        },
      ),
    );
  }
}
