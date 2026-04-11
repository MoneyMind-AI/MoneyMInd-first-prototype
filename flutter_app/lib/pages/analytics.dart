import 'dart:math';

import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  String _period = 'week';

  List<CategoryData> get displayData {
    if (_period == 'week') {
      return categories;
    }
    return categories
        .map((cat) => CategoryData(
              name: cat.name,
              emoji: cat.emoji,
              amount: (cat.amount * 4.2).round(),
              percentage: min(100, (cat.percentage * 4).round()),
              color: cat.color,
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final totalAmount = displayData.fold<int>(0, (sum, item) => sum + item.amount);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Аналитика 📊', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            const Text('Полная картина твоих расходов', style: TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
            const SizedBox(height: 16),
            _buildPeriodSwitcher(),
            const SizedBox(height: 16),
            _buildBarChart(),
            const SizedBox(height: 16),
            _buildCategoryList(totalAmount),
            const SizedBox(height: 16),
            _buildTipCards(),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSwitcher() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF121228),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x337C3AED)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Row(
        children: ['week', 'month'].map((period) {
          final active = _period == period;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _period = period),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: active ? const Color(0x337C3AED) : Colors.transparent,
                ),
                child: Text(
                  period == 'week' ? '📅 За неделю' : '🗓️ За месяц',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: active ? const Color(0xFFA78BFA) : const Color(0xFF6B7280),
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBarChart() {
    final maxValue = weeklyData.map((e) => e.amount).reduce(max).toDouble();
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
          const Text('По дням недели', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: weeklyData.map((entry) {
                final height = (entry.amount / maxValue) * 120;
                final isMax = entry.amount == maxValue;
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height: height,
                        width: 22,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: isMax ? const [Color(0xFFEF4444), Color(0xFF7C3AED)] : const [Color(0xFF7C3AED), Color(0xFF3B82F6)]),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(entry.day, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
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

  Widget _buildCategoryList(int totalAmount) {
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
          const Text('По категориям', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(width: 100, height: 100, child: _BudgetPieChart(data: displayData)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: displayData.map((cat) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(width: 8, height: 8, decoration: BoxDecoration(color: cat.color, shape: BoxShape.circle)),
                              const SizedBox(width: 8),
                              Text('${cat.emoji} ${cat.name}', style: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 13)),
                            ],
                          ),
                          Text('${cat.amount} с', style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Всего потрачено:', style: TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
            Text('$totalAmount сом', style: const TextStyle(color: Color(0xFFEF4444), fontSize: 16, fontWeight: FontWeight.w700)),
          ]),
        ],
      ),
    );
  }

  Widget _buildTipCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('🤖 AI СОВЕТЫ', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
        const SizedBox(height: 10),
        Column(
          children: aiTips.map((tip) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: tip.type == 'warning' ? tip.color.withOpacity(0.1) : tip.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: tip.color.withOpacity(0.25)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tip.icon, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tip.title, style: TextStyle(color: tip.type == 'warning' ? const Color(0xFFFCA5A5) : const Color(0xFF6EE7B7), fontSize: 13, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(tip.desc, style: const TextStyle(color: Color(0xFFC4B5FD), fontSize: 12, height: 1.4)),
                      ],
                    ),
                  )
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _BudgetPieChart extends StatelessWidget {
  final List<CategoryData> data;

  const _BudgetPieChart({required this.data});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _PieChartPainter(data),
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final List<CategoryData> data;

  _PieChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 24;
    final total = data.fold<int>(0, (sum, item) => sum + item.percentage);
    double startAngle = -pi / 2;
    for (final item in data) {
      final sweep = max(0.01, (item.percentage / max(total, 1)) * 2 * pi);
      paint.color = item.color;
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 12), startAngle, sweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
