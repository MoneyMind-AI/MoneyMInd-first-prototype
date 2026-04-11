import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  final VoidCallback onLoginTap;
  final VoidCallback onRegisterTap;

  const WelcomePage({super.key, required this.onLoginTap, required this.onRegisterTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060612),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(top: -40, left: MediaQuery.of(context).size.width / 2 - 120, child: Container(width: 240, height: 240, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF7C3AED).withOpacity(0.22), Colors.transparent])),),),
            Positioned(bottom: -20, right: -60, child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF3B82F6).withOpacity(0.18), Colors.transparent])),),),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('MoneyMind AI', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w800, letterSpacing: -1)),
                    const SizedBox(height: 16),
                    const Text('Управляй своими финансами просто и умно.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFA78BFA), fontSize: 16)),
                    const SizedBox(height: 48),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(onPressed: onLoginTap, style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))), child: const Text('Войти', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700))),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(onPressed: onRegisterTap, style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56), side: const BorderSide(color: Color(0xFF7C3AED)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))), child: const Text('Зарегистрироваться', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white))),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
