import 'package:flutter/material.dart';
import 'package:mizan/providers/auth_provider.dart';
import 'package:mizan/providers/theme_provider.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';
import 'package:provider/provider.dart';
import '../widgets/menu_card.dart';
import 'currency_converter_screen.dart';
import 'installments_screen.dart';
import 'expenses_tracker_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    final user = context.watch<UserProvider>().user;
    
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Image.asset("assets/images/logo (2).png", height: 50),
        ),
        title: const Text('ميزان'),
        actions: [
          // زر تبديل الثيم
          IconButton(
            icon: Icon(
              context.watch<ThemeProvider>().isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            onPressed: () => context.read<ThemeProvider>().toggleTheme(),
            tooltip: 'تبديل الوضع',
          ),
          // زر الملف الشخصي
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
            tooltip: 'الملف الشخصي',
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: colors.primary,
              ),
              child: Text(
                user != null ? 'مرحباً، ${user.name}' : 'ميزان',
                style: TextStyle(
                  color: colors.onPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('تسجيل الخروج'),
              onTap: () {
                context.read<UserProvider>().logout();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // بطاقة ترحيب
          if (user != null)
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, colors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: colors.onPrimary.withOpacity(0.2),
                    child: Text(
                      user.name.substring(0, 1).toUpperCase(),
                      style: TextStyle(
                        color: colors.onPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'مرحباً، ${user.name}',
                          style: TextStyle(
                            color: colors.onPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'رصيدك: ${user.balance.toStringAsFixed(2)} ج.م',
                          style: TextStyle(
                            color: colors.onPrimary.withOpacity(0.9),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          
          // القائمة الرئيسية
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child:GridView.count(
  crossAxisCount: 2,
  mainAxisSpacing: 16,
  crossAxisSpacing: 16,
  children: [
    // 🔹 بطاقة بأيقونة
    MenuCard.asset(
      title: 'تحويل العملات',
      assetPath: 'assets/images/dolar.png',
      imageSize: 100,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CurrencyConverterScreen()),
      ),
    ),
    
    MenuCard.asset(
      title: 'الأقساط',
      assetPath: 'assets/images/aqsat.jpg',
        imageSize: 100,

      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const InstallmentsScreen()),
      ),
    ),
    
    MenuCard.asset(
      title: 'المصروفات',
      assetPath: 'assets/images/masrouf.png',
      imageSize: 200,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ExpensesTrackerScreen()),
      ),
    ),
    
    MenuCard.asset(
      title: 'الملف الشخصي',
      assetPath: "assets/images/data.jpg",
      imageSize: 200,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()),
      ),
    ),
  ],
)
            ),
          ),
        ],
      ),
    );
  }
}