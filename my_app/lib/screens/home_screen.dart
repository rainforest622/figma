import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';
import '../widgets/gypsy_card.dart';
import '../widgets/mobile_layout.dart';
import '../widgets/wobble_animation.dart'; // Import the wobble animation

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MobileLayout(
      currentPath: '/',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildStatsCards(),
            const SizedBox(height: 24),
            _buildTodaysMission(),
            const SizedBox(height: 24),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildQuoteCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuoteCard() {
    return const GypsyCard(
      delay: 0.8,
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center, // Center content horizontally
        children: [
          Text('🔮', style: TextStyle(fontSize: 40)),
          SizedBox(height: 8),
          Text(
            '"每一次学习都是通往未来的魔法"',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4),
          Text(
            '— 今日箴言',
            style: TextStyle(color: AppColors.pink200, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        RotationTransition(
          turns: _controller,
          child: const Text('🌟', style: TextStyle(fontSize: 60)),
        ),
        const SizedBox(height: 8),
        const Text(
          'NexusMajor',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: AppColors.yellow300,
            shadows: [
              Shadow(
                color: Colors.black54,
                blurRadius: 4,
                offset: Offset(2, 2),
              )
            ]
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          '你的专业成长魔法书 ✨',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.pink200,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards() {
    final stats = [
      {'icon': LucideIcons.star, 'value': "42", 'label': "已点亮节点", 'color': AppColors.yellow300},
      {'icon': LucideIcons.zap, 'value': "78%", 'label': "总体进度", 'color': AppColors.cyan300},
      {'icon': LucideIcons.crown, 'value': "5级", 'label': "当前等级", 'color': AppColors.pink300},
    ];

    return Row(
      children: stats.asMap().entries.map((entry) {
        int idx = entry.key;
        Map<String, dynamic> stat = entry.value;
        return Expanded(
          child: GypsyCard(
            delay: idx * 0.1,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(stat['icon'] as IconData, color: stat['color'] as Color, size: 32),
                const SizedBox(height: 8),
                Text(
                  stat['value'] as String,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white),
                ),
                const SizedBox(height: 2),
                Text(
                  stat['label'] as String,
                  style: const TextStyle(fontSize: 10, color: AppColors.pink200, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTodaysMission() {
    return GypsyCard(
      delay: 0.3,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(LucideIcons.sparkles, color: AppColors.yellow300, size: 20),
              SizedBox(width: 8),
              Text(
                '今日任务',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.yellow300),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildMissionItem(
            '1',
            '完成数据结构练习',
            '还需 30 分钟',
            '🎯',
            [AppColors.yellow400, AppColors.orange400],
          ),
          const SizedBox(height: 12),
          _buildMissionItem(
            '2',
            '与AI导师对话',
            '巩固算法知识',
            '💬',
            [AppColors.cyan400, Colors.blue],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {
        'title': "✨ 技能宇宙",
        'subtitle': "探索你的知识星空",
        'path': "/skill-universe",
      },
      {
        'title': "📊 能力雷达",
        'subtitle': "查看五维能力图",
        'path': "/ability-radar",
      },
      {
        'title': "🎯 职业匹配",
        'subtitle': "找到最佳职业路径",
        'path': "/career-match",
      },
      {
        'title': "🔮 AI导师",
        'subtitle': "开启智慧对话",
        'path': "/ai-tutor",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            '快速入口',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.yellow300),
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return GestureDetector(
              onTap: () => context.go(action['path']!),
              child: WobbleAnimation(
                child: GypsyCard(
                  delay: 0.4 + index * 0.1,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center, // Center content horizontally
                    children: [
                      Text(action['title']!.split(" ")[0], style: const TextStyle(fontSize: 32)),
                      const SizedBox(height: 8),
                      Text(
                        action['title']!.split(" ").sublist(1).join(" "),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        action['subtitle']!,
                        style: const TextStyle(color: AppColors.pink200, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMissionItem(String number, String title, String subtitle, String emoji, List<Color> gradientColors) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.purple700.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.yellow300.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradientColors),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(color: AppColors.purple900, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: AppColors.pink200, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(emoji, style: const TextStyle(fontSize: 24)),
        ],
      ),
    );
  }
}
