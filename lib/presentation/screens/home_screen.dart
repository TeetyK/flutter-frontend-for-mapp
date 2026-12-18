import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../application/auth_notifier.dart';
import '../../../application/banking_notifier.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/helpers.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mobile Banking'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthNotifier>().logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
          ),
        ],
      ),
      body: const HomeBody(),
      bottomNavigationBar: const BottomNav(currentIndex: 0),
    );
  }
}

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BankingNotifier>().loadAccounts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BankingNotifier>(
      builder: (ctx, banking, child) {
        if (banking.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (banking.accounts.isEmpty) {
          return const Center(child: Text('ไม่พบบัญชีธนาคาร', style: TextStyle(color: AppTheme.textSecondary)));
        }
        return RefreshIndicator(
          onRefresh: () => banking.loadAccounts(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: banking.accounts.length,
            itemBuilder: (ctx, i) {
              final acc = banking.accounts[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(20),
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                    child: const Icon(Icons.account_balance, color: AppTheme.primary),
                  ),
                  title: Text(acc.typeLabel, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  subtitle: Text('เลขที่บัญชี ${maskAccount(acc.accountNumber)}'),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(thbFormat.format(acc.balance), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppTheme.textPrimary)),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: acc.isLocked ? AppTheme.danger : AppTheme.accent, borderRadius: BorderRadius.circular(4)),
                        child: Text(acc.isLocked ? 'ถูกล็อก' : 'ปกติ', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  onTap: () {
                    context.read<BankingNotifier>().loadTransactions(acc.id);
                    Navigator.pushNamed(context, '/transactions', arguments: acc);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
