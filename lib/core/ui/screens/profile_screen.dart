import 'package:flutter/material.dart';
import 'package:mizan/core/ui/dialogs/confirm_dialog.dart';
import 'package:mizan/providers/auth_provider.dart';
import 'package:mizan/providers/theme_provider.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';
import 'package:provider/provider.dart';
import 'register_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    final user = context.watch<UserProvider>().user;
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي')),
      body: user == null
          ? const Center(child: Text('لا توجد بيانات مستخدم'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: colors.primary,
                    child: Text(
                      user.name.substring(0, 1).toUpperCase(),
                      style: TextStyle(color: colors.onPrimary, fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(user.name, style: Theme.of(context).textTheme.titleLarge),
                  Text(user.email, style: TextStyle(color: colors.onSurface.withOpacity(0.7))),
                  const SizedBox(height: 24),
                  Card(
                    color: colors.surface,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _infoRow('الدولة', user.country),
                          _infoRow('الراتب', '${user.salary.toStringAsFixed(2)} ج.م'),
                          _infoRow('الرصيد', '${user.balance.toStringAsFixed(2)} ج.م'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SwitchListTile(
                    title: const Text('الوضع الداكن'),
                    secondary: Icon(themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode, color: colors.accent),
                    value: themeProvider.isDarkMode,
                    onChanged: (_) => themeProvider.toggleTheme(),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child:ElevatedButton.icon(
  onPressed: () async {
    final confirmed = await ConfirmDialog.show(
      context: context,
      content: 'هل تريد تسجيل الخروج من حسابك؟',
      confirmText: 'خروج',
      isDestructive: false,
    );
    
    if (confirmed == true && context.mounted) {
      await context.read<UserProvider>().logout();
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const RegisterScreen()),
          (route) => false,
        );
      }
    }
  },
  icon: const Icon(Icons.logout),
  label: const Text('تسجيل الخروج'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.error,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value),
        ],
      ),
    );
  }
}