import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAdd;
  final VoidCallback onChat;

  const BottomNav({super.key, required this.currentIndex, required this.onTap, required this.onAdd, required this.onChat});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A).withOpacity(0.95),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0x4D7C3AED)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavButton(icon: Icons.home, label: 'Главная', active: currentIndex == 0, onTap: () => onTap(0)),
          _NavButton(icon: Icons.bar_chart, label: 'Аналитика', active: currentIndex == 1, onTap: () => onTap(1)),
          GestureDetector(
            onTap: onAdd,
            child: Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)]),
                boxShadow: [BoxShadow(color: Color(0x4D7C3AED), blurRadius: 20, offset: Offset(0, 8))],
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
          ),
          GestureDetector(
            onTap: onChat,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.chat_bubble_outline, color: const Color(0xFF6B7280), size: 22),
                const SizedBox(height: 4),
                const Text('AI Чат', style: TextStyle(color: Color(0xFF6B7280), fontSize: 10)),
              ],
            ),
          ),
          _NavButton(icon: Icons.person_outline, label: 'Профиль', active: currentIndex == 2, onTap: () => onTap(2)),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavButton({required this.icon, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? const Color(0xFFA78BFA) : const Color(0xFF6B7280), size: 22),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: active ? const Color(0xFFA78BFA) : const Color(0xFF6B7280), fontSize: 10)),
        ],
      ),
    );
  }
}
