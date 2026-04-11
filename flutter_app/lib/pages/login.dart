import 'dart:async';

import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  final void Function(String email, String password) onLogin;

  const LoginPage({super.key, required this.onLogin});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _showPassword = false;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _error = null;
    });
    if (_emailController.text.trim().isEmpty || _passwordController.text.trim().isEmpty) {
      setState(() => _error = 'Заполни все поля');
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 900));
    setState(() => _loading = false);
    widget.onLogin(_emailController.text.trim(), _passwordController.text.trim());
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060612),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(top: -40, left: MediaQuery.of(context).size.width / 2 - 140, child: Container(width: 280, height: 280, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF7C3AED).withOpacity(0.25), Colors.transparent])),),),
            Positioned(bottom: 0, right: -80, child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF3B82F6).withOpacity(0.18), Colors.transparent])),),),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  const Spacer(),
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(32), gradient: const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)]), boxShadow: [BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.35), blurRadius: 24, offset: const Offset(0, 12))]),
                    child: const Center(child: Text('🤖', style: TextStyle(fontSize: 48))),
                  ),
                  const SizedBox(height: 24),
                  const Text('MoneyMind AI', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('Управляй деньгами умно', style: TextStyle(color: Color(0xFFA78BFA), fontSize: 14)),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: const Color(0xFF100F24), borderRadius: BorderRadius.circular(32), border: Border.all(color: const Color(0x337C3AED))),
                    child: Column(children: [
                      _buildTextField(controller: _emailController, hint: 'example@gmail.com', label: 'Email', icon: Icons.mail_outline, keyboardType: TextInputType.emailAddress),
                      const SizedBox(height: 16),
                      _buildPasswordField(),
                      if (_error != null) ...[
                        const SizedBox(height: 16),
                        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0x1FEF4444), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0x3FEF4444))), child: Row(children: const [Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 18), SizedBox(width: 8), Expanded(child: Text('Заполни все поля', style: TextStyle(color: Color(0xFFFCA5A5), fontSize: 13)))]),),
                      ],
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _loading ? null : _submit,
                        style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(56), backgroundColor: const Color(0xFF7C3AED), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))),
                        child: _loading
                            ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                            : const Text('Войти 🚀', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(child: Container(height: 1, color: const Color(0xFF1F2937))),
                        const Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text('или', style: TextStyle(color: Color(0xFF4B5563), fontSize: 12))),
                        Expanded(child: Container(height: 1, color: const Color(0xFF1F2937))),
                      ]),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loading
                            ? null
                            : () {
                                _emailController.text = 'demo@gmail.com';
                                _passwordController.text = 'demo1234';
                                Future.delayed(const Duration(milliseconds: 500), _submit);
                              },
                        style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(52), backgroundColor: const Color(0xFF111827), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22), side: const BorderSide(color: Color(0x1FFFFFFF)))),
                        child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.android, color: Colors.white, size: 18), SizedBox(width: 10), Text('Войти через Google', style: TextStyle(color: Colors.white, fontSize: 15))]),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 18),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/register'),
                    child: const Text('Нет аккаунта? Регистрация', style: TextStyle(color: Color(0xFFA78BFA), fontWeight: FontWeight.w600)),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required String hint, required String label, required IconData icon, TextInputType keyboardType = TextInputType.text}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
      const SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0x337C3AED))),
        child: Row(children: [
          Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Icon(icon, color: const Color(0xFF7C3AED), size: 18)),
          Expanded(child: TextField(controller: controller, keyboardType: keyboardType, style: const TextStyle(color: Colors.white), decoration: InputDecoration(border: InputBorder.none, hintText: hint, hintStyle: const TextStyle(color: Color(0xFF6B7280)))),),
        ]),
      ),
    ]);
  }

  Widget _buildPasswordField() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Пароль', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
      const SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0x337C3AED))),
        child: Row(children: [
          const Padding(padding: EdgeInsets.symmetric(horizontal: 14), child: Icon(Icons.lock_outline, color: Color(0xFF7C3AED), size: 18)),
          Expanded(child: TextField(controller: _passwordController, obscureText: !_showPassword, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(border: InputBorder.none, hintText: '••••••••', hintStyle: TextStyle(color: Color(0xFF6B7280)))),),
          IconButton(icon: Icon(_showPassword ? Icons.visibility_off : Icons.visibility, color: const Color(0xFF6B7280)), onPressed: () => setState(() => _showPassword = !_showPassword)),
        ]),
      ),
    ]);
  }
}
