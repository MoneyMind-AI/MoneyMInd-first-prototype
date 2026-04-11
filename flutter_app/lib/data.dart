import 'package:flutter/material.dart';

class CategoryData {
  final String name;
  final String emoji;
  final int amount;
  final int percentage;
  final Color color;

  CategoryData({
    required this.name,
    required this.emoji,
    required this.amount,
    required this.percentage,
    required this.color,
  });
}

class TransactionData {
  final String title;
  final String category;
  final String date;
  final String amount;
  final bool negative;

  TransactionData({
    required this.title,
    required this.category,
    required this.date,
    required this.amount,
    required this.negative,
  });
}

class AITip {
  final String icon;
  final String title;
  final String desc;
  final String type;
  final Color color;

  AITip({
    required this.icon,
    required this.title,
    required this.desc,
    required this.type,
    required this.color,
  });
}

class AchievementData {
  final String title;
  final String desc;
  final String status;
  final bool unlocked;
  final String xp;
  final int? progress;
  final int? total;
  final IconData icon;

  AchievementData({
    required this.title,
    required this.desc,
    required this.status,
    required this.unlocked,
    required this.xp,
    this.progress,
    this.total,
    required this.icon,
  });
}

class ChartPoint {
  final String day;
  final int amount;

  ChartPoint({required this.day, required this.amount});
}

final weeklyData = <ChartPoint>[
  ChartPoint(day: 'Пн', amount: 5200),
  ChartPoint(day: 'Вт', amount: 4200),
  ChartPoint(day: 'Ср', amount: 3600),
  ChartPoint(day: 'Чт', amount: 5700),
  ChartPoint(day: 'Пт', amount: 4800),
  ChartPoint(day: 'Сб', amount: 3300),
  ChartPoint(day: 'Вс', amount: 2900),
];

final categories = <CategoryData>[ 
  CategoryData(name: 'Еда', emoji: '🍔', amount: 6100, percentage: 31, color: const Color(0xFF7C3AED)),
  CategoryData(name: 'Транспорт', emoji: '🚕', amount: 4200, percentage: 21, color: const Color(0xFF3B82F6)),
  CategoryData(name: 'Игры', emoji: '🎮', amount: 2800, percentage: 14, color: const Color(0xFF8B5CF6)),
  CategoryData(name: 'Развлечения', emoji: '🎬', amount: 2400, percentage: 12, color: const Color(0xFF06B6D4)),
  CategoryData(name: 'Продукты', emoji: '🛒', amount: 2100, percentage: 10, color: const Color(0xFF10B981)),
  CategoryData(name: 'Одежда', emoji: '👕', amount: 1700, percentage: 8, color: const Color(0xFFF59E0B)),
  CategoryData(name: 'Техника', emoji: '💻', amount: 1100, percentage: 4, color: const Color(0xFFE11D48)),
];

final transactions = <TransactionData>[
  TransactionData(title: 'Бургер', category: 'Еда', date: 'Сегодня', amount: '-420 сом', negative: true),
  TransactionData(title: 'Такси', category: 'Транспорт', date: 'Сегодня', amount: '-250 сом', negative: true),
  TransactionData(title: 'Подарок', category: 'Развлечения', date: 'Вчера', amount: '-900 сом', negative: true),
  TransactionData(title: 'Зарплата', category: 'Доход', date: '3 дня назад', amount: '+18 000 сом', negative: false),
];

final aiTips = <AITip>[
  AITip(
    icon: '🍔',
    title: 'Слишком много фастфуда',
    desc: 'Ты тратишь 4 000 сом/нед на еду. Готовь дома 3 дня — сэкономишь 1 200 сом.',
    type: 'warning',
    color: const Color(0xFFEF4444),
  ),
  AITip(
    icon: '🚕',
    title: 'Оптимизируй транспорт',
    desc: 'Замени утреннее такси на автобус — 300 сом в день = 9 000 сом в месяц.',
    type: 'warning',
    color: const Color(0xFFF59E0B),
  ),
  AITip(
    icon: '✅',
    title: 'Игры под контролем',
    desc: 'Хорошо! Расходы на игры снизились на 20% по сравнению с прошлой неделей.',
    type: 'success',
    color: const Color(0xFF10B981),
  ),
];

final achievements = <AchievementData>[
  AchievementData(title: 'Контроль расходов', desc: '3 дня без лишних трат', status: 'success', unlocked: true, xp: '+15 XP', icon: Icons.shield),
  AchievementData(title: 'Экономист', desc: 'Сэкономил 1 000 сом', status: 'success', unlocked: true, xp: '+20 XP', icon: Icons.local_fire_department),
  AchievementData(title: 'Первый шаг', desc: 'Добавил первую трату', status: 'success', unlocked: true, xp: '+5 XP', icon: Icons.star),
  AchievementData(title: 'Риск', desc: 'Траты слишком быстрые', status: 'warning', unlocked: true, xp: '−10 XP', icon: Icons.warning),
  AchievementData(title: 'Снайпер бюджета', desc: 'Держи бюджет 7 дней', status: 'locked', unlocked: false, xp: '+30 XP', progress: 3, total: 7, icon: Icons.flag),
  AchievementData(title: 'Инвестор', desc: 'Сэкономь 10 000 сом', status: 'locked', unlocked: false, xp: '+50 XP', progress: 1000, total: 10000, icon: Icons.trending_up),
];

class UserProfile {
  String name;
  String email;
  double balance;
  int level;
  int age;

  UserProfile({
    required this.name,
    required this.email,
    required this.balance,
    required this.level,
    required this.age,
  });
}

final categoryKeywords = {
  'еда': 'Еда',
  'бургер': 'Еда',
  'такси': 'Транспорт',
  'игра': 'Игры',
  'кино': 'Развлечения',
  'продукт': 'Продукты',
  'шопинг': 'Одежда',
  'компьютер': 'Техника',
};

CategoryData detectCategory(String description) {
  final name = categoryKeywords.entries
      .firstWhere((entry) => description.toLowerCase().contains(entry.key), orElse: () => const MapEntry('other', 'Другое'))
      .value;
  return categories.firstWhere(
    (cat) => cat.name == name,
    orElse: () => CategoryData(name: 'Другое', emoji: '💸', amount: 0, percentage: 0, color: const Color(0xFF8B5CF6)),
  );
}
