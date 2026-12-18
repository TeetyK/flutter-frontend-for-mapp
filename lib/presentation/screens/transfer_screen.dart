import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../../application/banking_notifier.dart';
import '../../domain/entities/account.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/helpers.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _toCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  Account? _selectedFrom;

  @override
  void dispose() {
    _toCtrl.dispose();
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('โอนเงิน')),
      body: Consumer<BankingNotifier>(
        builder: (ctx, banking, child) {
          if (banking.accounts.isEmpty) {
            return const Center(child: Text('ไม่พบบัญชีต้นทาง'));
          }
          if (_selectedFrom == null) {
            _selectedFrom = banking.accounts.first;
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('บัญชีต้นทาง', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppTheme.textSecondary)),
                const SizedBox(height: 8),
                DropdownButtonFormField<Account>(
                  initialValue: _selectedFrom,
                  items: banking.accounts
                      .map((a) => DropdownMenuItem(value: a, child: Text('${a.typeLabel} • ${maskAccount(a.accountNumber)}')))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedFrom = v),
                  decoration: const InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12)))),
                ),
                const SizedBox(height: 20),
                const Text('เลขที่บัญชีปลายทาง', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppTheme.textSecondary)),
                const SizedBox(height: 8),
                TextField(
                  controller: _toCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'กรอกเลขที่บัญชี', prefixIcon: Icon(Icons.account_box_outlined)),
                ),
                const SizedBox(height: 20),
                const Text('จำนวนเงิน', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppTheme.textSecondary)),
                const SizedBox(height: 8),
                TextField(
                  controller: _amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'จำนวนเงิน (฿)', prefixIcon: Icon(Icons.attach_money)),
                ),
                const SizedBox(height: 20),
                const Text('หมายเหตุ (ถ้ามี)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppTheme.textSecondary)),
                const SizedBox(height: 8),
                TextField(
                  controller: _noteCtrl,
                  decoration: const InputDecoration(labelText: 'ตัวอย่าง: ค่าสินค้า, โอนให้พ่อแม่'),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () async {
                      final amount = double.tryParse(_amountCtrl.text) ?? 0;
                      if (amount <= 0 || _toCtrl.text.isEmpty) {
                        Fluttertoast.showToast(
                          msg: 'กรอกข้อมูลให้ครบถ้วน',
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          backgroundColor: Colors.orange,
                          textColor: Colors.white,
                        );
                        return;
                      }
                      final ok = await context.read<BankingNotifier>().transfer(
                        fromAccountId: _selectedFrom!.id,
                        toAccountNumber: _toCtrl.text.trim(),
                        amount: amount,
                        note: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
                      );
                      if (ok && context.mounted) {
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('ยืนยันโอนเงิน', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: const BottomNav(currentIndex: 2),
    );
  }
}
