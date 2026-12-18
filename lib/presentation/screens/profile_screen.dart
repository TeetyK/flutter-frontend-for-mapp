import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../application/auth_notifier.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthNotifier>(
      builder: (ctx, auth, child) {
        final user = auth.user;
        return Scaffold(
          appBar: AppBar(title: const Text('โปรไฟล์')),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const CircleAvatar(radius: 50, backgroundColor: AppTheme.primary, child: Icon(Icons.person, size: 50, color: Colors.white)),
              const SizedBox(height: 16),
              Center(child: Text(user?.name ?? '-', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
              const SizedBox(height: 8),
              Center(child: Text(user?.email ?? '-', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14))),
              const SizedBox(height: 24),
              ListTile(leading: const Icon(Icons.email_outlined), title: const Text('อีเมล'), subtitle: Text(user?.email ?? '-')),
              ListTile(leading: const Icon(Icons.phone_outlined), title: const Text('เบอร์โทรศัพท์'), subtitle: Text(user?.phone ?? '-')),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: AppTheme.danger),
                title: const Text('ออกจากระบบ', style: TextStyle(color: AppTheme.danger)),
                onTap: () async {
                  await auth.logout();
                  if (context.mounted) {
                    Navigator.pushReplacementNamed(context, '/login');
                  }
                },
              ),
            ],
          ),
          bottomNavigationBar: const BottomNav(currentIndex: 3),
        );
      },
    );
  }
}
