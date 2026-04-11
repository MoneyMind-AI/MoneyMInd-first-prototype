import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';
import 'package:money_mind_flutter/pages/achievements.dart';
import 'package:money_mind_flutter/pages/analytics.dart';
import 'package:money_mind_flutter/pages/dashboard.dart';
import 'package:money_mind_flutter/pages/profile.dart';
import 'package:money_mind_flutter/widgets/bottom_nav.dart';

class AppShell extends StatefulWidget {
  final UserProfile user;
  final VoidCallback onLogout;
  final ValueChanged<double> onUpdateBalance;

  const AppShell({super.key, required this.user, required this.onLogout, required this.onUpdateBalance});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      DashboardPage(user: widget.user),
      AnalyticsPage(),
      ProfilePage(user: widget.user, onLogout: widget.onLogout, onUpdateBalance: widget.onUpdateBalance),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060612),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF060612), Color(0xFF080814)],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: Container(
              height: 220,
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.2,
                  colors: [Color(0xFF7C3AED), Colors.transparent],
                ),
              ),
            ),
          ),
          SafeArea(child: IndexedStack(index: _selectedIndex, children: _pages)),
        ],
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        onAdd: () => Navigator.pushNamed(context, '/add'),
        onChat: () => Navigator.pushNamed(context, '/chat'),
      ),
    );
  }
}
