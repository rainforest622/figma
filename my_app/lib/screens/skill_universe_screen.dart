import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/mobile_layout.dart';
import '../widgets/gypsy_card.dart';
import '../theme/app_theme.dart';
import '../widgets/wobble_animation.dart'; // Import the wobble animation

enum SkillStatus { completed, available, locked }

class SkillNode {
  final String id;
  final String name;
  final String emoji;
  final SkillStatus status;
  final double progress;
  final String description;
  final List<String>? children;

  SkillNode({
    required this.id,
    required this.name,
    required this.emoji,
    required this.status,
    required this.progress,
    required this.description,
    this.children,
  });
}

class SkillUniverseScreen extends StatefulWidget {
  const SkillUniverseScreen({super.key});

  @override
  State<SkillUniverseScreen> createState() => _SkillUniverseScreenState();
}

class _SkillUniverseScreenState extends State<SkillUniverseScreen> {
  final skillNodes = <SkillNode>[
    SkillNode(id: "1", name: "程序设计基础", emoji: "💻", status: SkillStatus.completed, progress: 100, description: "C/Python基础语法", children: ["2", "3"]),
    SkillNode(id: "2", name: "数据结构", emoji: "🌳", status: SkillStatus.completed, progress: 100, description: "链表、树、图等", children: ["4", "5"]),
    SkillNode(id: "3", name: "计算机组成", emoji: "⚙️", status: SkillStatus.available, progress: 65, description: "硬件原理", children: ["6"]),
    SkillNode(id: "4", name: "算法分析", emoji: "🧮", status: SkillStatus.available, progress: 45, description: "排序、搜索算法", children: ["7"]),
    SkillNode(id: "5", name: "数据库系统", emoji: "🗄️", status: SkillStatus.available, progress: 30, description: "SQL与NoSQL", children: ["8"]),
    SkillNode(id: "6", name: "操作系统", emoji: "🖥️", status: SkillStatus.locked, progress: 0, description: "进程、内存管理", children: ["9"]),
    SkillNode(id: "7", name: "机器学习", emoji: "🤖", status: SkillStatus.locked, progress: 0, description: "AI算法基础"),
    SkillNode(id: "8", name: "分布式系统", emoji: "🌐", status: SkillStatus.locked, progress: 0, description: "微服务架构"),
    SkillNode(id: "9", name: "云计算", emoji: "☁️", status: SkillStatus.locked, progress: 0, description: "容器与K8s"),
  ];

  @override
  Widget build(BuildContext context) {
    return MobileLayout(
      currentPath: '/skill-universe',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildProgressOverview(),
            const SizedBox(height: 24),
            _buildSkillTree(),
          ],
        ),
      ),
    );
  }

  void _showNodeDetails(SkillNode node) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return GypsyCard(
              padding: const EdgeInsets.all(24),
              child: ListView(
                controller: scrollController,
                children: [
                  Center(
                    child: Text(node.emoji, style: const TextStyle(fontSize: 60)),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Text(
                      node.name,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.yellow300),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(node.description, style: const TextStyle(color: AppColors.pink200, fontSize: 14)),
                  ),
                  const SizedBox(height: 24),
                  _buildDetailSection(
                    '📚 学习资源',
                    '• 核心教材：《算法导论》第3章\n• 视频课程：数据结构基础\n• 练习题：LeetCode Top 100',
                  ),
                  const SizedBox(height: 16),
                  _buildDetailSection(
                    '🎯 解锁条件',
                    node.children != null && node.children!.isNotEmpty
                        ? "完成当前节点后解锁下一级节点"
                        : "这是终极技能节点",
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.yellow400,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text(
                      '开始学习 ✨',
                      style: TextStyle(color: AppColors.purple900, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailSection(String title, String content) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.purple700.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.yellow300.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: AppColors.pink200, fontSize: 14, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      children: [
        WobbleAnimation(
          child: Text('✨', style: TextStyle(fontSize: 50)),
        ),
        SizedBox(height: 8),
        Text(
          '技能宇宙',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: AppColors.yellow300,
          ),
        ),
        SizedBox(height: 4),
        Text(
          '点亮你的知识星空',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.pink200,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressOverview() {
    return GypsyCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.sparkles, color: AppColors.yellow300, size: 20),
                  SizedBox(width: 8),
                  Text('总体进度', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
              Text('42/60', style: TextStyle(color: AppColors.yellow300, fontWeight: FontWeight.w900, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.purple900.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.yellow300.withOpacity(0.3)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: const LinearProgressIndicator(
                value: 0.7,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.yellow400),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildProgressLegend(LucideIcons.checkCircle, '已完成: 2', AppColors.green400),
              _buildProgressLegend(LucideIcons.star, '进行中: 3', AppColors.yellow300),
              _buildProgressLegend(LucideIcons.lock, '未解锁: 4', Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressLegend(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: AppColors.pink200, fontSize: 12)),
      ],
    );
  }

  Widget _buildSkillTree() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              Text('📚', style: TextStyle(fontSize: 20)),
              SizedBox(width: 8),
              Text(
                '知识路径',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.yellow300),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: skillNodes.length,
          itemBuilder: (context, index) {
            final node = skillNodes[index];
            return _buildSkillNode(node, index);
          },
        ),
      ],
    );
  }

  Widget _buildSkillNode(SkillNode node, int index) {
    Color statusColor;
    IconData statusIcon;

    switch (node.status) {
      case SkillStatus.completed:
        statusColor = AppColors.green400;
        statusIcon = LucideIcons.checkCircle;
        break;
      case SkillStatus.available:
        statusColor = AppColors.yellow300;
        statusIcon = LucideIcons.star;
        break;
      case SkillStatus.locked:
        statusColor = Colors.grey;
        statusIcon = LucideIcons.lock;
        break;
    }

    return GestureDetector(
      onTap: () {
        if (node.status != SkillStatus.locked) {
          _showNodeDetails(node);
        }
      },
      child: GypsyCard(
        delay: index * 0.1,
        padding: const EdgeInsets.all(16),
        child: Opacity(
          opacity: node.status == SkillStatus.locked ? 0.6 : 1.0,
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: statusColor, width: 2),
                    ),
                    child: Center(child: Text(node.emoji, style: const TextStyle(fontSize: 24))),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(node.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(width: 8),
                            Icon(statusIcon, color: statusColor, size: 18),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(node.description, style: const TextStyle(color: AppColors.pink200, fontSize: 12)),
                      ],
                    ),
                  ),
                  if (node.status != SkillStatus.locked)
                    const Icon(LucideIcons.chevronDown, color: AppColors.yellow300),
                ],
              ),
              if (node.status != SkillStatus.locked)
                Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('进度', style: TextStyle(color: AppColors.pink200, fontSize: 12)),
                          Text('${node.progress.toInt()}%', style: const TextStyle(color: AppColors.yellow300, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: node.progress / 100,
                        backgroundColor: AppColors.purple900.withOpacity(0.5),
                        valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
