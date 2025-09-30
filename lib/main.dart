import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/user/user_home_screen.dart';
import 'screens/admin/admin_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  final isUser = prefs.getBool('isUser') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn, isUser: isUser));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final bool isUser;

  const MyApp({super.key, required this.isLoggedIn, required this.isUser});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'توثيق ذو محمد',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ar', '')],
      locale: const Locale('ar'),
      theme: ThemeData(primarySwatch: Colors.blue),
      home: _getHomeScreen(isLoggedIn, isUser),
      debugShowCheckedModeBanner: false,
    );
  }

  static Widget _getHomeScreen(bool isLoggedIn, bool isUser) {
    if (!isLoggedIn) return const LoginScreen();
    if (isUser) return const UserHomeScreen();
    return const AdminDashboardScreen();
  }
}