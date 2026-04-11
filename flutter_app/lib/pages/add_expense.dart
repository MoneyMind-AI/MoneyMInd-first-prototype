import 'dart:async';

import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';

class AddExpensePage extends StatefulWidget {
  final VoidCallback onSave;

  const AddExpensePage({super.key, required this.onSave});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  CategoryData? _selectedCategory;
  CategoryData? _aiCategory;
  bool _aiThinking = false;
  bool _aiDone = false;
  String _date = 'Сегодня';
  bool _saved = false;
  Timer? _typingTimer;

  @override
  void initState() {
    super.initState();
    _descriptionController.addListener(_detectCategory);
  }

  @override
  void dispose() {
    _descriptionController.removeListener(_detectCategory);
    _descriptionController.dispose();
    _amountController.dispose();
    _typingTimer?.cancel();
    super.dispose();
  }

  void _detectCategory() {
    final text = _descriptionController.text;
    if (text.length < 2) {
      setState(() {
        _aiCategory = null;
        _aiDone = false;
      });
      return;
    }
    setState(() {
      _aiThinking = true;
      _aiDone = false;
    });
    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(milliseconds: 800), () {
      final category = detectCategory(text);
      setState(() {
        _aiCategory = category;
        _selectedCategory = category;
        _aiThinking = false;
        _aiDone = true;
      });
    });
  }

  void _saveExpense() {
    if (_descriptionController.text.isEmpty || _amountController.text.isEmpty) return;
    setState(() => _saved = true);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Сохранено!')));
    Future.delayed(const Duration(milliseconds: 800), () {
      widget.onSave();
    });
  }

  @override
  Widget build(BuildContext context) {
    final active = _descriptionController.text.isNotEmpty && _amountController.text.isNotEmpty;
    return Scaffold(
      backgroundColor: const Color(0xFF060612),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14)),
                    child: const Icon(Icons.arrow_back, color: Color(0xFF9CA3AF), size: 20),
                  ),
                ),
                const SizedBox(width: 14),
                const Text('➕ Добавить трату', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
              ]),
              const SizedBox(height: 20),
              _buildInputCard(
                title: 'Описание',
                child: TextField(
                  controller: _descriptionController,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  decoration: const InputDecoration(border: InputBorder.none, hintText: 'Бургер, такси, кино...', hintStyle: TextStyle(color: Color(0xFF6B7280))),
                ),
              ),
              const SizedBox(height: 12),
              if (_aiThinking || _aiDone) _buildAIStatus(),
              _buildInputCard(
                title: 'Сумма (сом)',
                child: Row(children: [
                  const Text('−', style: TextStyle(color: Color(0xFF7C3AED), fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Color(0xFFEF4444), fontSize: 28, fontWeight: FontWeight.w800),
                      decoration: const InputDecoration(border: InputBorder.none, hintText: '0', hintStyle: TextStyle(color: Color(0xFF6B7280))),
                    ),
                  ),
                  const Text('сом', style: TextStyle(color: Color(0xFF6B7280), fontSize: 16)),
                ]),
              ),
              const SizedBox(height: 12),
              _buildCategoryPicker(),
              const SizedBox(height: 12),
              _buildDateSelector(),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: active ? _saveExpense : null,
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: active ? const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)]) : null,
                    color: active ? null : const Color(0xFF111827),
                    boxShadow: active ? [BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.35), blurRadius: 20, offset: const Offset(0, 10))] : null,
                  ),
                  child: Center(
                    child: Text(_saved ? 'Сохранено!' : '➕ Сохранить', style: TextStyle(color: active ? Colors.white : const Color(0xFF4B5563), fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputCard({required String title, required Widget child}) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF121228), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0x337C3AED))),
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
        const SizedBox(height: 10),
        child,
      ]),
    );
  }

  Widget _buildAIStatus() {
    final bgColor = _aiDone ? const Color(0xFF0F766E).withOpacity(0.12) : const Color(0xFF7C3AED).withOpacity(0.12);
    final borderColor = _aiDone ? const Color(0xFF0F766E).withOpacity(0.35) : const Color(0xFF7C3AED).withOpacity(0.4);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: borderColor)),
      child: Row(children: [
        Icon(_aiThinking ? Icons.autorenew : Icons.light_mode, color: _aiThinking ? const Color(0xFFA78BFA) : const Color(0xFF10B981), size: 18),
        const SizedBox(width: 10),
        Expanded(child: Text(_aiThinking ? '🤖 AI думает...' : 'AI определил: ${_aiCategory?.name ?? 'Другое'} ${_aiCategory?.emoji ?? ''}', style: TextStyle(color: _aiThinking ? const Color(0xFFA78BFA) : const Color(0xFF6EE7B7), fontSize: 13))),
      ]),
    );
  }

  Widget _buildCategoryPicker() {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF121228), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0x337C3AED))),
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Категория', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: categories.map((cat) {
            final isActive = _selectedCategory?.name == cat.name;
            return GestureDetector(
              onTap: () => setState(() => _selectedCategory = cat),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 80,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0x337C3AED) : const Color(0x14FFFFFF),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isActive ? const Color(0x997C3AED) : Colors.transparent),
                ),
                child: Column(children: [Text(cat.emoji, style: const TextStyle(fontSize: 22)), const SizedBox(height: 6), Text(cat.name, style: TextStyle(color: isActive ? const Color(0xFFA78BFA) : const Color(0xFF6B7280), fontSize: 11))]),
              ),
            );
          }).toList(),
        ),
      ]),
    );
  }

  Widget _buildDateSelector() {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF121228), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0x337C3AED))),
      padding: const EdgeInsets.all(16),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Дата', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
          const SizedBox(height: 6),
          Text('📅 $_date', style: const TextStyle(color: Colors.white, fontSize: 15)),
        ]),
        Row(children: ['Сегодня', 'Вчера'].map((option) {
          final selected = _date == option;
          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: GestureDetector(
              onTap: () => setState(() => _date = option),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: selected ? const Color(0x337C3AED) : const Color(0x14FFFFFF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(option, style: TextStyle(color: selected ? const Color(0xFFA78BFA) : const Color(0xFF6B7280), fontSize: 12)),
              ),
            ),
          );
        }).toList()),
      ]),
    );
  }
}
