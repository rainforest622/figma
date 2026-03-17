import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/mobile_layout.dart';
import '../widgets/gypsy_card.dart';
import '../theme/app_theme.dart';
import '../widgets/wobble_animation.dart'; // Import the wobble animation

class JobMatch {
  final String id;
  final String title;
  final String emoji;
  final int match;
  final List<String> skills;
  final String salary;
  final String gap;
  final List<String> companies;

  JobMatch({
    required this.id,
    required this.title,
    required this.emoji,
    required this.match,
    required this.skills,
    required this.salary,
    required this.gap,
    required this.companies,
  });
}

class CareerMatchScreen extends StatefulWidget {
  const CareerMatchScreen({super.key});

  @override
  State<CareerMatchScreen> createState() => _CareerMatchScreenState();
}

class _CareerMatchScreenState extends State<CareerMatchScreen> {
  final jobMatches = <JobMatch>[
    JobMatch(id: "1", title: "后端开发工程师", emoji: "💻", match: 85, skills: ["数据库", "分布式系统", "操作系统"], salary: "15K-25K", gap: "需要加强：微服务架构、Redis", companies: ["字节跳动", "阿里巴巴", "腾讯"]),
    JobMatch(id: "2", title: "算法工程师", emoji: "🤖", match: 78, skills: ["机器学习", "数据结构", "算法分析"], salary: "18K-30K", gap: "需要加强：深度学习框架、模型优化", companies: ["百度", "商汤科技", "旷视科技"]),
    JobMatch(id: "3", title: "全栈工程师", emoji: "🎨", match: 72, skills: ["前端框架", "后端开发", "数据库"], salary: "12K-22K", gap: "需要加强：React/Vue、Node.js", companies: ["美团", "京东", "滴滴"]),
    JobMatch(id: "4", title: "数据分析师", emoji: "📊", match: 68, skills: ["数据挖掘", "统计学", "可视化"], salary: "10K-18K", gap: "需要加强：Python数据分析、SQL优化", companies: ["网易", "携程", "拼多多"]),
  ];

  @override
  Widget build(BuildContext context) {
    return MobileLayout(
      currentPath: '/career-match',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildMatchOverview(),
            const SizedBox(height: 24),
            _buildJobMatchesList(jobMatches),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      children: [
        WobbleAnimation(
          child: Text('🎯', style: TextStyle(fontSize: 50)),
        ),
        SizedBox(height: 8),
        Text(
          '职业匹配',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: AppColors.yellow300,
          ),
        ),
        SizedBox(height: 4),
        Text(
          '找到最适合你的职业路径',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.pink200,
          ),
        ),
      ],
    );
  }

  Widget _buildMatchOverview() {
    return GypsyCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(LucideIcons.sparkles, color: AppColors.yellow300, size: 20),
              SizedBox(width: 8),
              Text('匹配概览', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildOverviewCard('2', '高匹配', AppColors.green400),
              const SizedBox(width: 12),
              _buildOverviewCard('1', '中匹配', AppColors.yellow400),
              const SizedBox(width: 12),
              _buildOverviewCard('1', '待提升', AppColors.orange400),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(String count, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.purple700.withOpacity(0.4),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.yellow300.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(count, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: color)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: AppColors.pink200, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildJobMatchesList(List<JobMatch> jobMatches) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              Text('✨', style: TextStyle(fontSize: 20)),
              SizedBox(width: 8),
              Text(
                '推荐岗位',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.yellow300),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: jobMatches.length,
          itemBuilder: (context, index) {
            final job = jobMatches[index];
            return _buildJobMatchCard(context, job, index);
          },
        ),
      ],
    );
  }

  Widget _buildJobMatchCard(BuildContext context, JobMatch job, int index) {
    Color matchColor;
    String matchLabel;

    if (job.match >= 80) {
      matchColor = AppColors.green400;
      matchLabel = "非常匹配";
    } else if (job.match >= 70) {
      matchColor = AppColors.yellow400;
      matchLabel = "较为匹配";
    } else {
      matchColor = AppColors.orange400;
      matchLabel = "需要提升";
    }

    return GestureDetector(
      onTap: () => _showJobDetails(context, job),
      child: GypsyCard(
        delay: index * 0.1,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: matchColor, width: 2),
                  ),
                  child: Center(child: Text(job.emoji, style: const TextStyle(fontSize: 28))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(job.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          const Icon(LucideIcons.chevronRight, color: AppColors.yellow300),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(job.salary, style: const TextStyle(color: AppColors.pink200, fontSize: 12)),
                          const Text(' · ', style: TextStyle(color: AppColors.pink300, fontSize: 12)),
                          Text(matchLabel, style: TextStyle(color: matchColor, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: job.skills.map((skill) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.cyan400.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.cyan400.withOpacity(0.3)),
                          ),
                          child: Text(skill, style: const TextStyle(color: AppColors.cyan300, fontSize: 10)),
                        )).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('匹配度', style: TextStyle(color: AppColors.pink200, fontSize: 12)),
                    Text('${job.match}%', style: const TextStyle(color: AppColors.yellow300, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 4),
                LinearProgressIndicator(
                  value: job.match / 100,
                  backgroundColor: AppColors.purple900.withOpacity(0.5),
                  valueColor: AlwaysStoppedAnimation<Color>(matchColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showJobDetails(BuildContext context, JobMatch job) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return GypsyCard(
              padding: const EdgeInsets.all(24),
              child: ListView(
                controller: scrollController,
                children: [
                  Center(
                    child: Text(job.emoji, style: const TextStyle(fontSize: 60)),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Text(
                      job.title,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.yellow300),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.purple700.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.yellow300.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(LucideIcons.target, color: AppColors.yellow300, size: 16),
                          const SizedBox(width: 8),
                          Text(
                            '匹配度 ${job.match}%',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [AppColors.yellow400, AppColors.orange400]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Text('💰 薪资范围', style: TextStyle(color: AppColors.purple900, fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(job.salary, style: const TextStyle(color: AppColors.purple900, fontWeight: FontWeight.w900, fontSize: 24)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailSection('🎯 技能要求', job.skills, AppColors.cyan400),
                  const SizedBox(height: 16),
                  _buildDetailSection('🏢 招聘企业', job.companies, AppColors.pink300),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.purple700.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.orange400.withOpacity(0.3)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(LucideIcons.alertCircle, color: AppColors.orange400, size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('⚠️ 能力缺口', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 8),
                              Text(job.gap, style: const TextStyle(color: AppColors.pink200, fontSize: 14, height: 1.5)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.yellow400,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text(
                      '🎯 制定学习路径',
                      style: TextStyle(color: AppColors.purple900, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('关闭', style: TextStyle(color: AppColors.yellow300)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailSection(String title, List<String> items, Color color) {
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
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Text(item, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            )).toList(),
          ),
        ],
      ),
    );
  }
}
