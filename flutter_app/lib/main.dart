import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';
import 'package:money_mind_flutter/pages/add_expense.dart';
import 'package:money_mind_flutter/pages/ai_chat.dart';
import 'package:money_mind_flutter/pages/login.dart';
import 'package:money_mind_flutter/pages/profile.dart';
import 'package:money_mind_flutter/pages/register.dart';
import 'package:money_mind_flutter/pages/welcome.dart';
import 'package:money_mind_flutter/widgets/app_shell.dart';

void main() {
  runApp(const MoneyMindApp());
}

class MoneyMindApp extends StatefulWidget {
  const MoneyMindApp({super.key});

  @override
  State<MoneyMindApp> createState() => _MoneyMindAppState();
}

class _MoneyMindAppState extends State<MoneyMindApp> {
  UserProfile? _user;

  bool get isLoggedIn => _user != null;

  void _login(String email, String password) {
    setState(() {
      _user = UserProfile(
        name: email.split('@').first.capitalize(),
        email: email,
        balance: 12500,
        level: 62,
        age: 25,
      );
    });
  }

  void _register(UserProfile user) {
    setState(() {
      _user = user;
    });
  }

  void _logout() {
    setState(() {
      _user = null;
    });
  }

  void _updateBalance(double value) {
    if (_user == null) return;
    setState(() {
      _user!.balance = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MoneyMind AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5CF6), brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF060612),
        fontFamily: 'Roboto',
      ),
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => WelcomePage(
              onLoginTap: () => Navigator.pushReplacementNamed(context, '/login'),
              onRegisterTap: () => Navigator.pushReplacementNamed(context, '/register'),
            ),
        '/login': (context) => LoginPage(onLogin: (email, password) {
              _login(email, password);
              Navigator.pushReplacementNamed(context, '/home');
            }),
        '/register': (context) => RegisterPage(onRegister: (user) {
              _register(user);
              Navigator.pushReplacementNamed(context, '/home');
            }),
        '/home': (context) => AppShell(
              user: _user ?? UserProfile(name: 'Guest', email: 'guest@example.com', balance: 12500, level: 62, age: 25),
              onLogout: () {
                _logout();
                Navigator.pushReplacementNamed(context, '/welcome');
              },
              onUpdateBalance: _updateBalance,
            ),
        '/add': (context) => AddExpensePage(onSave: () => Navigator.pop(context)),
        '/chat': (context) => const AIChatPage(),
      },
    );
  }
}

extension StringCasingExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
