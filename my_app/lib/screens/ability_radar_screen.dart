// screens/ability_radar_screen.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../widgets/mobile_layout.dart';
import '../widgets/gypsy_card.dart';
import '../theme/app_theme.dart';
import '../widgets/wobble_animation.dart'; // Import the wobble animation

class AbilityRadarScreen extends StatefulWidget {
  const AbilityRadarScreen({super.key});

  @override
  State<AbilityRadarScreen> createState() => _AbilityRadarScreenState();
}

class _AbilityRadarScreenState extends State<AbilityRadarScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _headerController;

  final radarData = [
    RadarDataPoint(subject: '理论\n基础', current: 85, target: 95),
    RadarDataPoint(subject: '实操\n能力', current: 70, target: 90),
    RadarDataPoint(subject: '前沿\n技术', current: 55, target: 85),
    RadarDataPoint(subject: '通识\n素养', current: 75, target: 80),
    RadarDataPoint(subject: '综合\n应用', current: 65, target: 88),
  ];

  final dimensions = [
    DimensionData(
      id: 'theory',
      name: '理论基础',
      value: 85,
      trend: TrendType.up,
      change: '+5',
      icon: '📚',
    ),
    DimensionData(
      id: 'practice',
      name: '实操能力',
      value: 70,
      trend: TrendType.up,
      change: '+8',
      icon: '💪',
    ),
    DimensionData(
      id: 'frontier',
      name: '前沿技术',
      value: 55,
      trend: TrendType.down,
      change: '-2',
      icon: '🚀',
    ),
    DimensionData(
      id: 'literacy',
      name: '通识素养',
      value: 75,
      trend: TrendType.up,
      change: '+3',
      icon: '🎨',
    ),
    DimensionData(
      id: 'application',
      name: '综合应用',
      value: 65,
      trend: TrendType.up,
      change: '+6',
      icon: '⚡',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MobileLayout(
      currentPath: '/ability-radar',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24).copyWith(bottom: 120),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildOverallScore(),
            const SizedBox(height: 24),
            _buildRadarChart(),
            const SizedBox(height: 24),
            _buildDimensionDetails(),
            const SizedBox(height: 24),
            _buildActionButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const SizedBox(height: 16),
        AnimatedBuilder(
          animation: _headerController,
          builder: (context, child) {
            return Transform.scale(
              scale: 1.0 + _headerController.value * 0.1,
              child: const Text('📊', style: TextStyle(fontSize: 60)),
            );
          },
        ),
        const SizedBox(height: 8),
        const Text(
          '能力雷达',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: AppColors.yellow300,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          '五维度全面评估',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.pink200,
          ),
        ),
      ],
    );
  }

  Widget _buildOverallScore() {
    return GypsyCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.workspace_premium, color: AppColors.yellow300, size: 24),
                SizedBox(width: 8),
                Text(
                  '综合评分',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 70),
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      AppColors.yellow300,
                      AppColors.orange300,
                      AppColors.pink300,
                    ],
                  ).createShader(bounds),
                  child: Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.trending_up, color: AppColors.green400, size: 16),
                SizedBox(width: 4),
                Text(
                  '本周提升 +4.2%',
                  style: TextStyle(
                    color: AppColors.green400,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadarChart() {
    return GypsyCard(
      delay: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text('🎯', style: TextStyle(fontSize: 20)),
                SizedBox(width: 8),
                Text(
                  '能力分布',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.yellow300,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.purple900.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.yellow300.withOpacity(0.2),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 280,
                    child: RadarChart(
                      RadarChartData(
                        radarShape: RadarShape.polygon,
                        tickCount: 5,
                        ticksTextStyle: const TextStyle(
                          color: AppColors.yellow300,
                          fontSize: 9,
                        ),
                        radarBorderData: const BorderSide(
                          color: AppColors.yellow300,
                          width: 1,
                        ),
                        gridBorderData: const BorderSide(
                          color: AppColors.yellow300,
                          width: 0.5,
                        ),
                        tickBorderData: const BorderSide(
                          color: Colors.transparent,
                        ),
                        getTitle: (index, angle) {
                          return RadarChartTitle(
                            text: radarData[index].subject,
                            angle: angle,
                          );
                        },
                        titleTextStyle: const TextStyle(
                          color: AppColors.yellow200,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                        dataSets: [
                          // 当前水平
                          RadarDataSet(
                            fillColor: AppColors.cyan400.withOpacity(0.5),
                            borderColor: AppColors.cyan400,
                            borderWidth: 3,
                            entryRadius: 3,
                            dataEntries: radarData
                                .map((e) => RadarEntry(value: e.current))
                                .toList(),
                          ),
                          // 目标水平
                          RadarDataSet(
                            fillColor: AppColors.yellow300.withOpacity(0.2),
                            borderColor: AppColors.yellow300,
                            borderWidth: 2,
                            entryRadius: 2,
                            dataEntries: radarData
                                .map((e) => RadarEntry(value: e.target))
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildLegendItem(AppColors.cyan400, '当前水平'),
                      const SizedBox(width: 24),
                      _buildLegendItem(AppColors.yellow300, '目标水平'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.pink200,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildDimensionDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Text('💎', style: TextStyle(fontSize: 20)),
              SizedBox(width: 8),
              Text(
                '维度详情',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.yellow300,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...dimensions.asMap().entries.map((entry) {
          final index = entry.key;
          final dimension = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildDimensionCard(dimension, index),
          );
        }),
      ],
    );
  }

  Widget _buildDimensionCard(DimensionData dimension, int index) {
    return WobbleAnimation(
      child: GypsyCard(
        delay: 0.3 + index * 0.05,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  // Icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.purple500, AppColors.pink500],
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.yellow300,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        dimension.icon,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              dimension.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  dimension.trend == TrendType.up
                                      ? Icons.trending_up
                                      : Icons.trending_down,
                                  color: dimension.trend == TrendType.up
                                      ? AppColors.green400
                                      : Colors.red,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  dimension.change,
                                  style: TextStyle(
                                    color: dimension.trend == TrendType.up
                                        ? AppColors.green400
                                        : Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 8,
                                decoration: BoxDecoration(
                                  color: AppColors.purple900.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: dimension.value / 100,
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween(
                                      begin: 0,
                                      end: dimension.value / 100,
                                    ),
                                    duration: Duration(
                                      milliseconds: 800 + index * 100,
                                    ),
                                    curve: Curves.easeOut,
                                    builder: (context, value, child) {
                                      return FractionallySizedBox(
                                        widthFactor: value,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                AppColors.cyan400,
                                                Colors.blue,
                                              ],
                                            ),
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 30,
                              child: Text(
                                '${dimension.value}',
                                style: const TextStyle(
                                  color: AppColors.yellow300,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Tips
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.purple700.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.yellow300.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    const Text('💡', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _getTipText(dimension.value),
                        style: const TextStyle(
                          color: AppColors.pink200,
                          fontSize: 12,
                        ),
                      ),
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

  String _getTipText(int value) {
    if (value < 70) {
      return '建议：加强这一维度的学习和练习';
    } else if (value < 85) {
      return '建议：保持良好学习状态，继续提升';
    } else {
      return '建议：已达到优秀水平，可以挑战更高难度';
    }
  }

  Widget _buildActionButton() {
    return GestureDetector(
      onTap: () {
        // 处理点击
      },
      child: GypsyCard(
        delay: 0.8,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.yellow400, AppColors.orange400],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              '🎯 制定提升计划',
              style: TextStyle(
                color: AppColors.purple900,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 数据模型
class RadarDataPoint {
  final String subject;
  final double current;
  final double target;

  RadarDataPoint({
    required this.subject,
    required this.current,
    required this.target,
  });
}

enum TrendType { up, down }

class DimensionData {
  final String id;
  final String name;
  final int value;
  final TrendType trend;
  final String change;
  final String icon;

  DimensionData({
    required this.id,
    required this.name,
    required this.value,
    required this.trend,
    required this.change,
    required this.icon,
  });
}
