import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/mobile_layout.dart';
import '../widgets/gypsy_card.dart';
import '../theme/app_theme.dart';
import '../widgets/wobble_animation.dart'; // Import the wobble animation

enum MessageType { user, ai }

class Message {
  final String id;
  final MessageType type;
  final String content;
  final DateTime timestamp;

  Message({
    required this.id,
    required this.type,
    required this.content,
    required this.timestamp,
  });
}

class AITutorScreen extends StatefulWidget {
  const AITutorScreen({super.key});

  @override
  State<AITutorScreen> createState() => _AITutorScreenState();
}

class _AITutorScreenState extends State<AITutorScreen> {
  final List<Message> _messages = [
    Message(id: "1", type: MessageType.ai, content: "你好呀！我是你的AI导师小星✨ 有什么我可以帮助你的吗？", timestamp: DateTime.now()),
  ];
  final TextEditingController _textController = TextEditingController();
  bool _isTyping = false;

  @override
  Widget build(BuildContext context) {
    return MobileLayout(
      currentPath: '/ai-tutor',
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(), // Dismiss keyboard on tap
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                reverse: true,
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return _buildMessageBubble(message);
                },
              ),
            ),
            if (_isTyping) _buildTypingIndicator(),
            if (_messages.length <= 1) _buildQuickQuestions(),
            _buildInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.purple500,
            child: Text('✨', style: TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 8),
          GypsyCard(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: List.generate(3, (index) => const Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.0),
                child: CircleAvatar(radius: 3, backgroundColor: AppColors.yellow300),
              )),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickQuestions() {
    final quickQuestions = [
      "什么是二叉树？🌳",
      "如何学习算法？📚",
      "职业规划建议？🎯",
      "数据结构重点？💡",
    ];

    return GypsyCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(LucideIcons.lightbulb, color: AppColors.yellow300, size: 16),
              SizedBox(width: 8),
              Text('快速提问', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 4, // Increased from 3 to 4 to make buttons shorter
            ),
            itemCount: quickQuestions.length,
            itemBuilder: (context, index) {
              final question = quickQuestions[index];
              return ElevatedButton(
                onPressed: () => _handleSendMessage(question),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.purple700.withOpacity(0.4),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(question, style: const TextStyle(color: Colors.white, fontSize: 12)),
              );
            },
          ),
        ],
      ),
    );
  }
  Widget _buildMessageBubble(Message message) {
    final isUser = message.type == MessageType.user;
    return Row(
      mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isUser)
          const CircleAvatar(
            backgroundColor: AppColors.purple500,
            child: Text('✨', style: TextStyle(fontSize: 20)),
          ),
        Flexible(
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isUser ? AppColors.yellow400 : AppColors.purple800.withOpacity(0.9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message.content, style: TextStyle(color: isUser ? AppColors.purple900 : Colors.white)),
                const SizedBox(height: 4),
                Text(
                  '${message.timestamp.hour}:${message.timestamp.minute}',
                  style: TextStyle(color: isUser ? AppColors.purple700 : AppColors.pink200, fontSize: 10),
                ),
              ],
            ),
          ),
        ),
        if (isUser)
          const CircleAvatar(
            backgroundColor: AppColors.cyan400,
            child: Text('😊', style: TextStyle(fontSize: 20)),
          ),
      ],
    );
  }
  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          WobbleAnimation(
            child: Text('🔮', style: TextStyle(fontSize: 50)),
          ),
          SizedBox(height: 8),
          Text(
            'AI导师',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppColors.yellow300,
            ),
          ),
          SizedBox(height: 4),
          Text(
            '苏格拉底式智慧对话',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.pink200,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return GypsyCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: '输入你的问题...',
                hintStyle: TextStyle(color: AppColors.pink200),
                border: InputBorder.none,
              ),
              onSubmitted: _handleSendMessage,
            ),
          ),
          IconButton(
            icon: const Icon(LucideIcons.send, color: AppColors.yellow300),
            onPressed: () => _handleSendMessage(_textController.text),
          ),
        ],
      ),
    );
  }

  void _handleSendMessage(String text) {
    if (text.trim().isEmpty) return;

    _textController.clear();

    setState(() {
      _messages.insert(0, Message(id: DateTime.now().toString(), type: MessageType.user, content: text, timestamp: DateTime.now()));
      _isTyping = true;
    });

    Timer(const Duration(milliseconds: 1500), () {
      setState(() {
        _messages.insert(0, Message(id: (DateTime.now().millisecondsSinceEpoch + 1).toString(), type: MessageType.ai, content: _getAIResponse(text), timestamp: DateTime.now()));
        _isTyping = false;
      });
    });
  }

  String _getAIResponse(String question) {
    if (question.contains("二叉树")) {
      return "二叉树是一种非常重要的数据结构！🌳 它的每个节点最多有两个子节点。让我用苏格拉底式的方法引导你：你觉得为什么二叉树要限制每个节点最多两个子节点呢？这样的限制有什么好处？";
    } else if (question.contains("算法")) {
      return "学习算法是一个循序渐进的过程！📚 建议你从基础排序算法开始，比如冒泡、选择、插入排序。你现在对哪种排序算法比较感兴趣呢？";
    } else if (question.contains("职业")) {
      return "职业规划需要结合你的兴趣和技能！🎯 根据你的技能树，我发现你在数据结构方面表现不错。你是想往算法方向发展，还是更倾向于工程实践呢？";
    } else if (question.contains("数据结构")) {
      return "数据结构的重点包括：数组、链表、栈、队列、树、图等。💡 每种结构都有其适用场景。你想先深入了解哪一个呢？我可以为你推荐相关的学习资源！";
    } else {
      return "这是个很好的问题！✨ 让我们一起思考：你觉得这个问题的核心是什么？有没有相关的知识可以联系起来？我会引导你自己找到答案！";
    }
  }
}
