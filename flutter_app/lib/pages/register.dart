import 'dart:async';

import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';

class RegisterPage extends StatefulWidget {
  final ValueChanged<UserProfile> onRegister;

  const RegisterPage({super.key, required this.onRegister});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _balanceController = TextEditingController();
  bool _showPassword = false;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    _balanceController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (_nameController.text.trim().isEmpty) {
      setState(() => _error = 'Введи имя');
      return;
    }
    if (_emailController.text.trim().isEmpty) {
      setState(() => _error = 'Введи email');
      return;
    }
    if (_passwordController.text.length < 4) {
      setState(() => _error = 'Пароль минимум 4 символа');
      return;
    }
    final balance = double.tryParse(_balanceController.text.replaceAll(' ', ''));
    if (balance == null || balance < 0) {
      setState(() => _error = 'Введи корректный начальный баланс');
      return;
    }

    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    setState(() => _loading = false);

    widget.onRegister(UserProfile(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      balance: balance,
      level: 62,
      age: int.tryParse(_ageController.text) ?? 25,
    ));
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060612),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(top: -40, left: MediaQuery.of(context).size.width / 2 - 140, child: Container(width: 280, height: 280, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF7C3AED).withOpacity(0.22), Colors.transparent])),),),
            Positioned(bottom: 0, left: -80, child: Container(width: 220, height: 220, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF06B6D4).withOpacity(0.16), Colors.transparent])),),),
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                    child: Row(children: const [Icon(Icons.arrow_back, color: Color(0xFF9CA3AF), size: 20), SizedBox(width: 8), Text('Назад', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14))]),
                  ),
                  const SizedBox(height: 24),
                  const Text('Создать аккаунт 🚀', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('AI проанализирует твои финансы сразу после регистрации', style: TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: const Color(0xFF100F24), borderRadius: BorderRadius.circular(32), border: Border.all(color: const Color(0x337C3AED))),
                    child: Column(children: [
                      _buildField(controller: _nameController, label: 'Имя', hint: 'Айбек', icon: Icons.person),
                      const SizedBox(height: 16),
                      _buildField(controller: _emailController, label: 'Email', hint: 'example@gmail.com', icon: Icons.mail_outline, keyboardType: TextInputType.emailAddress),
                      const SizedBox(height: 16),
                      _buildField(controller: _ageController, label: 'Возраст', hint: '18', icon: Icons.calendar_month, keyboardType: TextInputType.number),
                      const SizedBox(height: 16),
                      _buildField(controller: _balanceController, label: 'Начальный баланс', hint: '10 000', icon: Icons.account_balance_wallet, keyboardType: TextInputType.number),
                      const SizedBox(height: 16),
                      _buildPasswordField(),
                      if (_error != null) ...[
                        const SizedBox(height: 16),
                        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0x1FEF4444), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0x3FEF4444))), child: Row(children: const [Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 18), SizedBox(width: 8), Expanded(child: Text('Ошибка заполнения', style: TextStyle(color: Color(0xFFFCA5A5), fontSize: 13)))]),),
                      ],
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _loading ? null : _submit,
                        style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(56), backgroundColor: const Color(0xFF7C3AED), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))),
                        child: _loading ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5)) : const Text('Создать аккаунт ✨', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('Уже есть аккаунт? ', style: TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
                    GestureDetector(onTap: () => Navigator.pushReplacementNamed(context, '/login'), child: const Text('Войти', style: TextStyle(color: Color(0xFFA78BFA), fontWeight: FontWeight.w600, fontSize: 14))),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({required TextEditingController controller, required String label, required String hint, required IconData icon, TextInputType keyboardType = TextInputType.text}) {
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
          Expanded(child: TextField(controller: _passwordController, obscureText: !_showPassword, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(border: InputBorder.none, hintText: 'Минимум 4 символа', hintStyle: TextStyle(color: Color(0xFF6B7280)))),),
          IconButton(icon: Icon(_showPassword ? Icons.visibility_off : Icons.visibility, color: const Color(0xFF6B7280)), onPressed: () => setState(() => _showPassword = !_showPassword)),
        ]),
      ),
    ]);
  }
}
