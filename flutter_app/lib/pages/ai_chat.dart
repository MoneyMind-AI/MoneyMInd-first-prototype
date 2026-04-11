import 'dart:async';

import 'package:flutter/material.dart';

class AIChatPage extends StatefulWidget {
  const AIChatPage({super.key});

  @override
  State<AIChatPage> createState() => _AIChatPageState();
}

class _AIChatPageState extends State<AIChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final List<_ChatMessage> _messages = [
    _ChatMessage(id: '0', from: ChatSender.ai, text: '👋 Привет! Я твой AI финансовый ассистент. Спроси меня всё о деньгах!', tips: [
      '💡 Напиши: "хочу купить наушники за 3000"',
      '📊 Или: "дай совет по экономии"',
    ]),
  ];
  bool _isTyping = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    final userMessage = _ChatMessage(id: DateTime.now().toString(), from: ChatSender.user, text: text);
    setState(() {
      _messages.add(userMessage);
      _messageController.clear();
      _isTyping = true;
    });
    Future.delayed(const Duration(milliseconds: 1200), () {
      final aiResponse = _generateAIResponse(text);
      setState(() {
        _messages.add(aiResponse);
        _isTyping = false;
      });
    });
  }

  _ChatMessage _generateAIResponse(String userText) {
    final lower = userText.toLowerCase();
    final amountMatch = RegExp(r'\d+').firstMatch(lower);
    final amount = amountMatch != null ? int.parse(amountMatch.group(0)!) : 0;

    if (amount > 0) {
      final pct = (amount / 12500 * 100).round();
      final daysEarlier = (amount / 1750).round();
      if (amount > 12500 * 0.3) {
        return _ChatMessage(
          id: DateTime.now().toString(),
          from: ChatSender.ai,
          text: '⚠️ Это $pct% твоего текущего бюджета!',
          warning: 'Если купишь, деньги закончатся на $daysEarlier ${daysEarlier == 1 ? 'день' : 'дня'} раньше',
          tips: [
            'Попробуй подождать до следующей недели',
            'Ищи на OLX — возможно есть б/у дешевле',
            'Сравни цены в разных магазинах',
          ],
        );
      } else if (amount > 12500 * 0.1) {
        return _ChatMessage(
          id: DateTime.now().toString(),
          from: ChatSender.ai,
          text: '💡 Это $pct% бюджета — умеренная трата.',
          tips: [
            'Если это необходимо — покупай смело',
            'Останется ${(12500 - amount).toString()} сом',
          ],
        );
      } else {
        return _ChatMessage(
          id: DateTime.now().toString(),
          from: ChatSender.ai,
          text: '✅ Всего $pct% бюджета — небольшая трата, можно позволить!',
          tips: ['Это $amount сом — разумная сумма'],
        );
      }
    }

    if (lower.contains('баланс') || lower.contains('сколько') || lower.contains('остаток')) {
      return _ChatMessage(
        id: DateTime.now().toString(),
        from: ChatSender.ai,
        text: '💰 Твой текущий баланс: **12 500 сом**',
        tips: ['При текущем темпе трат хватит на ~7 дней', 'Попробуй сократить расходы на еду на 20%'],
      );
    }

    if (lower.contains('совет') || lower.contains('помог') || lower.contains('экономи')) {
      return _ChatMessage(
        id: DateTime.now().toString(),
        from: ChatSender.ai,
        text: '📊 Вот мои советы по твоим расходам:',
        tips: [
          '🍔 Еда — 40% бюджета, это много. Готовь дома 3 дня в неделю',
          '🚕 Такси — замени на маршрутку утром, сэкономишь 600 сом/мес',
          '🎮 Игры — купи на распродаже Steam, экономия 50-70%',
        ],
      );
    }

    if (lower.contains('привет') || lower.contains('hello') || lower.contains('хай')) {
      return _ChatMessage(
        id: DateTime.now().toString(),
        from: ChatSender.ai,
        text: '👋 Привет! Я твой AI финансовый ассистент.',
        tips: ['Спроси меня: "хочу купить X за Y сом"', 'Или: "дай совет по экономии"', 'Или: "какой у меня баланс?"'],
      );
    }

    return _ChatMessage(
      id: DateTime.now().toString(),
      from: ChatSender.ai,
      text: '🤖 Я анализирую твой запрос...',
      tips: ['Попробуй написать: "хочу купить наушники за 3000"', 'Или: "дай совет по экономии"'],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060612),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              decoration: const BoxDecoration(
                color: Color(0xFF0A0A14),
                border: Border(bottom: BorderSide(color: Color(0x337C3AED))),
              ),
              child: Row(
                children: [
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
                  Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)])),
                    child: const Center(child: Icon(Icons.smart_toy, color: Colors.white, size: 20)),
                  ),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                    Text('AI Финансовый ассистент 🤖', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                    SizedBox(height: 4),
                    Text('Онлайн', style: TextStyle(color: Color(0xFF10B981), fontSize: 11)),
                  ]),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                itemCount: _messages.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (_isTyping && index == _messages.length) {
                    return _buildTypingIndicator();
                  }
                  final message = _messages[index];
                  return _buildMessageBubble(message);
                },
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF0A0A14),
                border: Border(top: BorderSide(color: Color(0x337C3AED))),
              ),
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['Хочу купить наушники за 3000', 'Дай совет по экономии', 'Какой мой баланс?'].map((text) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () {
                              _messageController.text = text;
                              setState(() {});
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0x337C3AED),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Text(text, style: const TextStyle(color: Color(0xFFA78BFA), fontSize: 11)),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        onSubmitted: (_) => _sendMessage(),
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          filled: true,
                          fillColor: Color(0xFF1E1F30),
                          hintText: 'Написать ассистенту...',
                          hintStyle: TextStyle(color: Color(0xFF6B7280)),
                          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(18)), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        if (_messageController.text.trim().isNotEmpty) {
                          _sendMessage();
                        }
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF7C3AED),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Center(child: Icon(Icons.send, color: Colors.white)),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(_ChatMessage message) {
    final isUser = message.from == ChatSender.user;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser)
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)])),
              child: const Center(child: Icon(Icons.smart_toy, color: Colors.white, size: 18)),
            ),
          if (!isUser) const SizedBox(width: 10),
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                color: isUser ? const Color(0xFF7C3AED) : const Color(0xFF1E1F30),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                boxShadow: isUser ? [BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))] : null,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(message.text, style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.5)),
                if (message.warning != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: const Color(0x18EF4444), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0x3FEF4444))),
                    child: Text(message.warning!, style: const TextStyle(color: Color(0xFFFCA5A5), fontSize: 13)),
                  ),
                ],
                if (message.tips != null)
                  Column(
                    children: message.tips!.map((tip) => Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: const Color(0x147C3AED), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0x227C3AED))),
                          child: Text(tip, style: const TextStyle(color: Color(0xFFC4B5FD), fontSize: 12)),
                        )).toList(),
                  ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Row(children: [
      Container(width: 36, height: 36, decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)])), child: const Center(child: Icon(Icons.smart_toy, color: Colors.white, size: 18))),
      const SizedBox(width: 10),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: const Color(0xFF1E1F30), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0x337C3AED))),
        child: Row(children: List.generate(3, (index) => Container(margin: const EdgeInsets.symmetric(horizontal: 3), width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF7C3AED), shape: BoxShape.circle)))),
      ),
    ]);
  }
}

enum ChatSender { user, ai }

class _ChatMessage {
  final String id;
  final ChatSender from;
  final String text;
  final String? warning;
  final List<String>? tips;

  _ChatMessage({required this.id, required this.from, required this.text, this.warning, this.tips});
}
