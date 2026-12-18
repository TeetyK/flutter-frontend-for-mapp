import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../application/banking_notifier.dart';
import '../../domain/entities/account.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/helpers.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  Account? _acc;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is Account) {
      _acc = args;
      context.read<BankingNotifier>().loadTransactions(_acc!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _acc != null ? Text('ธุรกรรม - ${_acc!.accountNumber}') : const Text('ธุรกรรม'),
      ),
      body: _acc == null
          ? const Center(
              child: Text(
                'กรุณาเลือกบัญชีจากหน้าแรกก่อน',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : Consumer<BankingNotifier>(
              builder: (ctx, banking, child) {
                if (banking.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (banking.transactions.isEmpty) {
                  return const Center(child: Text('ไม่มีรายการธุรกรรม'));
                }
                return ListView.builder(
                  itemCount: banking.transactions.length,
                  itemBuilder: (ctx, i) => buildTransactionItem(banking.transactions[i]),
                );
              },
            ),
      bottomNavigationBar: const BottomNav(currentIndex: 1),
    );
  }
}
