import 'dart:math';

import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';

class DashboardPage extends StatelessWidget {
  final UserProfile user;

  const DashboardPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final balance = user.balance;
    final daysLeft = max(1, (balance / 1750).round());
    final maxSpend = weeklyData.map((e) => e.amount).reduce(max).toDouble();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 16),
            _buildBalanceCard(balance, daysLeft),
            const SizedBox(height: 16),
            _buildSpendingChart(maxSpend),
            const SizedBox(height: 16),
            _buildCategoriesSection(),
            const SizedBox(height: 16),
            _buildTransactionsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Добро пожаловать', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14)),
            const SizedBox(height: 4),
            Text('Привет, ${user.name} 👋', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
          ],
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/profile'),
          child: Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)]),
            ),
            child: Center(
              child: Text(user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceCard(double balance, int daysLeft) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF1E0A3C), Color(0xFF0D1B4B), Color(0xFF0A1628)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0x4D7C3AED)),
        boxShadow: [BoxShadow(color: Colors.deepPurple.withOpacity(0.2), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      padding: const EdgeInsets.all(24),
      child: Stack(
        children: [
          Positioned(
            top: -16,
            right: -24,
            child: Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [Colors.purple.withOpacity(0.18), Colors.transparent])),),
          ),
          Positioned(
            bottom: -20,
            left: -16,
            child: Container(width: 84, height: 84, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [Colors.blue.withOpacity(0.15), Colors.transparent])),),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('💰 Текущий баланс', style: TextStyle(color: Color(0xFFA78BFA), fontSize: 13)),
              const SizedBox(height: 12),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: balance),
                duration: const Duration(milliseconds: 1200),
                builder: (context, value, child) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(value.toInt().toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ' '), style: const TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w800)),
                      const SizedBox(width: 8),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 4),
                        child: Text('сом', style: TextStyle(color: Color(0xFFA78BFA), fontSize: 20)),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 14),
              Row(
                children: const [
                  Icon(Icons.trending_down, color: Color(0xFFEF4444), size: 14),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text('Потрачено сегодня: -700 сом', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpendingChart(double maxSpend) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF121228),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x337C3AED)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
            Text('📊 Расходы за неделю', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
            Text('7 дней', style: TextStyle(color: Color(0xFF7C3AED), fontSize: 12)),
          ]),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: weeklyData.map((point) {
                final barHeight = (point.amount / maxSpend) * 100;
                final isMax = point.amount == maxSpend;
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height: barHeight,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [isMax ? const Color(0xFFEF4444) : const Color(0xFF7C3AED), const Color(0xFF3B82F6)]),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(point.day, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF121228),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x337C3AED)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Категории расходов', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 16),
          ...categories.map((cat) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text('${cat.emoji} ${cat.name}', style: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 13)),
                      Text('${cat.amount} сом · ${cat.percentage}%', style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                    ]),
                    const SizedBox(height: 6),
                    Container(
                      height: 8,
                      decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(16)),
                      child: FractionallySizedBox(widthFactor: cat.percentage / 100, child: Container(decoration: BoxDecoration(color: cat.color, borderRadius: BorderRadius.circular(16)))),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildTransactionsSection() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF121228),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x337C3AED)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Последние траты', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/analytics'),
              child: const Text('Подробнее', style: TextStyle(color: Color(0xFF7C3AED), fontSize: 12)),
            ),
          ]),
          const SizedBox(height: 8),
          ...transactions.map((tx) => ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(tx.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                subtitle: Text('${tx.category} · ${tx.date}', style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
                trailing: Text(tx.amount, style: TextStyle(color: tx.negative ? const Color(0xFFEF4444) : const Color(0xFF10B981), fontWeight: FontWeight.w700)),
              )),
        ],
      ),
    );
  }
}
