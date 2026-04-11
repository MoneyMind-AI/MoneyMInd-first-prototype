import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';

class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Твои достижения 🏆', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            const Text('Зарабатывай XP и повышай уровень', style: TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
            const SizedBox(height: 16),
            _buildLevelCard(),
            const SizedBox(height: 16),
            _buildStatsGrid(),
            const SizedBox(height: 16),
            _buildAchievementsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelCard() {
    const level = 62;
    const maxLevel = 100;
    final progress = level / maxLevel;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(colors: [Color(0xFF1A0A3A), Color(0xFF0D1540)]),
        border: Border.all(color: const Color(0x4D7C3AED)),
        boxShadow: [BoxShadow(color: Colors.deepPurple.withOpacity(0.2), blurRadius: 24, offset: const Offset(0, 12))],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('Финансовый уровень', style: TextStyle(color: Color(0xFFA78BFA), fontSize: 12)),
              SizedBox(height: 6),
              Text('Хороший контроль 👍', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
            ]),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)]),
                boxShadow: [BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.5), blurRadius: 20, offset: const Offset(0, 8))],
              ),
              child: const Center(child: Text('💎', style: TextStyle(fontSize: 32))),
            ),
          ]),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: LinearProgressIndicator(value: progress, minHeight: 12, color: const Color(0xFF7C3AED), backgroundColor: const Color(0xFF111827)),
          ),
          const SizedBox(height: 10),
          const Align(alignment: Alignment.centerLeft, child: Text('ещё 38 XP до уровня Diamond', style: TextStyle(color: Color(0xFF6B7280), fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    final stats = [
      {'label': 'Дней без переборов', 'value': '3', 'color': const Color(0xFF10B981)},
      {'label': 'Сэкономлено', 'value': '1 000 с', 'color': const Color(0xFF10B981)},
      {'label': 'Трат сегодня', 'value': '2', 'color': const Color(0xFFF59E0B)},
      {'label': 'Достижений', 'value': '3/6', 'color': const Color(0xFF7C3AED)},
    ];
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: stats.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.2),
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Container(
          decoration: BoxDecoration(color: const Color(0xFF121228), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0x337C3AED))),
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(stat['value'] as String, style: TextStyle(color: stat['color'] as Color, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(stat['label'] as String, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
          ]),
        );
      },
    );
  }

  Widget _buildAchievementsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ДОСТИЖЕНИЯ', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
        const SizedBox(height: 10),
        Column(
          children: achievements.map((ach) {
            final config = _statusConfig(ach.status);
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: config.bg,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: config.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(color: config.iconBg, borderRadius: BorderRadius.circular(18)),
                    child: Icon(ach.icon, color: config.iconColor, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Expanded(child: Text(ach.unlocked ? ach.title : '🔒 ${ach.title}', style: TextStyle(color: ach.unlocked ? Colors.white : const Color(0xFF4B5563), fontWeight: FontWeight.w600, fontSize: 14))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: ach.unlocked ? Colors.white12 : Colors.transparent, borderRadius: BorderRadius.circular(100), border: ach.unlocked ? Border.all(color: config.border) : null),
                          child: Text(ach.xp, style: TextStyle(color: config.labelColor, fontSize: 11)),
                        ),
                      ]),
                      const SizedBox(height: 4),
                      Text(ach.desc, style: TextStyle(color: ach.unlocked ? const Color(0xFF9CA3AF) : const Color(0xFF374151), fontSize: 12)),
                      if (!ach.unlocked && ach.progress != null && ach.total != null) ...[
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: LinearProgressIndicator(value: ach.progress! / ach.total!, color: const Color(0xFF7C3AED), backgroundColor: const Color(0xFF111827), minHeight: 8),
                        ),
                        const SizedBox(height: 4),
                        Text('${ach.progress}/${ach.total}', style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
                      ],
                    ]),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  _StatusConfig _statusConfig(String status) {
    switch (status) {
      case 'success':
        return _StatusConfig(
          bg: const Color(0xFF0F1720),
          border: const Color(0x2610B981),
          iconBg: const Color(0x2210B981),
          iconColor: const Color(0xFF10B981),
          labelColor: const Color(0xFF6EE7B7),
        );
      case 'warning':
        return _StatusConfig(
          bg: const Color(0x1FEF4444),
          border: const Color(0x3FEF4444),
          iconBg: const Color(0x22EF4444),
          iconColor: const Color(0xFFEF4444),
          labelColor: const Color(0xFFFCA5A5),
        );
      default:
        return _StatusConfig(
          bg: const Color(0x1FFFFFFF),
          border: const Color(0x1FFFFFFF),
          iconBg: const Color(0x14FFFFFF),
          iconColor: const Color(0xFF4B5563),
          labelColor: const Color(0xFF374151),
        );
    }
  }
}

class _StatusConfig {
  final Color bg;
  final Color border;
  final Color iconBg;
  final Color iconColor;
  final Color labelColor;

  _StatusConfig({required this.bg, required this.border, required this.iconBg, required this.iconColor, required this.labelColor});
}
