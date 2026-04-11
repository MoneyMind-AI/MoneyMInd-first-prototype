import 'package:flutter/material.dart';
import 'package:money_mind_flutter/data.dart';

class ProfilePage extends StatefulWidget {
  final UserProfile user;
  final VoidCallback onLogout;
  final ValueChanged<double> onUpdateBalance;

  const ProfilePage({super.key, required this.user, required this.onLogout, required this.onUpdateBalance});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _editingBalance = false;
  final TextEditingController _balanceController = TextEditingController();

  @override
  void dispose() {
    _balanceController.dispose();
    super.dispose();
  }

  String get _levelLabel {
    if (widget.user.level >= 80) return 'Финансовый гений 💎';
    if (widget.user.level >= 50) return 'Хороший контроль 👍';
    return 'Есть потенциал 🌱';
  }

  Color get _levelColor {
    if (widget.user.level >= 80) return const Color(0xFFA78BFA);
    if (widget.user.level >= 50) return const Color(0xFF3B82F6);
    return const Color(0xFF10B981);
  }

  String get _aiInsight {
    if (widget.user.level >= 70) return '🔥 Отлично, ${widget.user.name}! Ты контролируешь расходы лучше большинства пользователей';
    if (widget.user.level >= 50) return '📈 ${widget.user.name}, ты тратишь чуть больше среднего. AI видит потенциал для роста!';
    return '⚠️ ${widget.user.name}, ты тратишь больше, чем 70% пользователей. AI готов помочь тебе это исправить';
  }

  void _saveBalance() {
    final value = double.tryParse(_balanceController.text.replaceAll(' ', ''));
    if (value != null) {
      widget.onUpdateBalance(value);
      setState(() {
        _editingBalance = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progressPercent = widget.user.level % 10 * 0.1;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/home'),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(color: const Color(0xFF1C1D2A), borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.arrow_back, color: Color(0xFF9CA3AF), size: 20),
                ),
              ),
              const SizedBox(width: 14),
              const Text('Профиль', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 16),
            _buildHeaderCard(),
            const SizedBox(height: 16),
            _buildLevelCard(progressPercent),
            const SizedBox(height: 16),
            _buildAIInsight(),
            const SizedBox(height: 16),
            _buildStatsSection(),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: widget.onLogout,
              icon: const Icon(Icons.logout),
              label: const Text('Выйти'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1F2937),
                minimumSize: const Size.fromHeight(52),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(colors: [Color(0xFF1E0A3C), Color(0xFF0D1B4B)]),
        border: Border.all(color: const Color(0x4D7C3AED)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)])),
            child: Center(child: Text(widget.user.name[0].toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800))),
          ),
          const SizedBox(height: 14),
          Text(widget.user.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(widget.user.email, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(24)),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                  Text('Баланс', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                  SizedBox(height: 4),
                  Text('Текущий', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                ]),
                Row(children: [
                  if (_editingBalance)
                    SizedBox(
                      width: 100,
                      child: TextField(
                        controller: _balanceController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(border: InputBorder.none, hintText: 'Баланс', hintStyle: TextStyle(color: Color(0xFF6B7280))),
                      ),
                    )
                  else
                    Text('${widget.user.balance.toInt()} сом', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () => setState(() {
                      if (_editingBalance) {
                        _saveBalance();
                      } else {
                        _balanceController.text = widget.user.balance.toInt().toString();
                      }
                      _editingBalance = !_editingBalance;
                    }),
                    child: Icon(_editingBalance ? Icons.check_circle : Icons.edit, color: const Color(0xFF7C3AED)),
                  ),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelCard(double progressPercent) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF121228), borderRadius: BorderRadius.circular(24), border: Border.all(color: _levelColor.withOpacity(0.3))),
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('📊 Финансовый уровень', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
            const SizedBox(height: 8),
            Text(_levelLabel, style: TextStyle(color: _levelColor, fontSize: 16, fontWeight: FontWeight.w700)),
          ]),
          Container(width: 60, height: 60, decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)])), child: const Center(child: Text('🤖', style: TextStyle(fontSize: 26)))),
        ]),
        const SizedBox(height: 18),
        ClipRRect(borderRadius: BorderRadius.circular(18), child: LinearProgressIndicator(value: widget.user.level / 100, minHeight: 12, color: _levelColor, backgroundColor: const Color(0xFF111827))),
        const SizedBox(height: 8),
        Text('еще ${100 - widget.user.level} XP до уровня Diamond', style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
      ]),
    );
  }

  Widget _buildAIInsight() {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF121228), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0x337C3AED))),
      padding: const EdgeInsets.all(16),
      child: Row(children: [
        Container(width: 42, height: 42, decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)])), child: const Center(child: Icon(Icons.smart_toy, color: Colors.white, size: 20))),
        const SizedBox(width: 12),
        Expanded(child: Text(_aiInsight, style: const TextStyle(color: Color(0xFFC4B5FD), fontSize: 13, height: 1.5))),
      ]),
    );
  }

  Widget _buildStatsSection() {
    final stats = [
      {'label': 'Уровень', 'value': '${widget.user.level}', 'color': _levelColor},
      {'label': 'Возраст', 'value': '${widget.user.age}', 'color': const Color(0xFF7C3AED)},
      {'label': 'Баланс', 'value': '${widget.user.balance.toInt()} с', 'color': const Color(0xFF10B981)},
      {'label': 'Email', 'value': widget.user.email, 'color': const Color(0xFF6B7280)},
    ];
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF121228), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0x337C3AED))),
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: stats.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 2.2),
        itemBuilder: (context, index) {
          final stat = stats[index];
          return Container(
            decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(18)),
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(stat['value'] as String, style: TextStyle(color: stat['color'] as Color, fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(stat['label'] as String, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
            ]),
          );
        },
      ),
    );
  }
}
