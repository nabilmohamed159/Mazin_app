
import 'package:flutter/material.dart';
import 'package:mizan/core/ui/screens/home_screen.dart';
import 'package:mizan/core/ui/screens/register_screen.dart';
import 'package:mizan/providers/auth_provider.dart';
import 'package:mizan/providers/currency_provider.dart';
import 'package:mizan/providers/theme_provider.dart';
import 'package:mizan/utils/theme/dark_theme.dart';
import 'package:mizan/utils/theme/light_theme.dart';
import 'package:provider/provider.dart';

class MizanApp extends StatelessWidget {
  const MizanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()..loadUser()),
            ChangeNotifierProvider(create: (_) => InstallmentProvider()..loadInstallments()), 

      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'ميزان',
            
            
            theme: LightTheme.data,
            darkTheme: DarkTheme.data,
            themeMode: themeProvider.themeMode,
            
            // الشاشة الأولى
            home: Consumer<UserProvider>(
              builder: (context, userProvider, _) {
                return userProvider.isLoggedIn 
                    ? const HomeScreen() 
                    : const RegisterScreen();
              },
            ),
          );
        },
      ),
    );
  }
}