# NexusMajor Flutter 迁移指南

## 📋 目录
1. [项目结构](#项目结构)
2. [依赖包安装](#依赖包安装)
3. [核心组件转换](#核心组件转换)
4. [完整代码示例](#完整代码示例)
5. [动画实现](#动画实现)

---

## 项目结构

```
lib/
├── main.dart                   # 应用入口
├── routes/
│   └── app_routes.dart         # 路由配置
├── theme/
│   └── app_theme.dart          # 主题配置（颜色、字体）
├── widgets/
│   ├── gypsy_card.dart         # 吉普赛风格卡片组件
│   ├── mobile_layout.dart      # 移动端布局（含底部导航）
│   └── background_decorations.dart  # 背景装饰元素
└── screens/
    ├── home_screen.dart        # 主页
    ├── skill_universe_screen.dart   # 技能宇宙
    ├── ability_radar_screen.dart    # 能力雷达
    ├── career_match_screen.dart     # 职业匹配
    └── ai_tutor_screen.dart         # AI导师
```

---

## 依赖包安装

在 `pubspec.yaml` 中添加以下依赖：

\`\`\`yaml
dependencies:
  flutter:
    sdk: flutter
  
  # 路由导航
  go_router: ^13.0.0
  
  # 图标
  lucide_icons: ^0.0.1
  # 或使用 flutter_feather_icons: ^2.0.0
  
  # 图表库（用于雷达图）
  fl_chart: ^0.66.0
  
  # 动画
  animations: ^2.0.11
  flutter_animate: ^4.5.0
  
  # 状态管理（可选）
  provider: ^6.1.1
  
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
\`\`\`

运行安装命令：
\`\`\`bash
flutter pub get
\`\`\`

---

## 核心组件转换对照表

| React 组件 | Flutter Widget | 说明 |
|-----------|----------------|------|
| \`<div>\` | \`Container\` / \`Column\` / \`Row\` | 布局容器 |
| \`<motion.div>\` | \`AnimatedContainer\` / \`TweenAnimationBuilder\` | 动画容器 |
| \`<button>\` | \`GestureDetector\` / \`InkWell\` / \`ElevatedButton\` | 按钮 |
| \`RouterProvider\` | \`GoRouter\` / \`Navigator 2.0\` | 路由 |
| \`useState\` | \`StatefulWidget\` + \`setState\` | 状态管理 |
| \`className\` | \`BoxDecoration\` / \`TextStyle\` | 样式 |
| \`Recharts\` | \`fl_chart\` | 图表库 |

---

## 颜色对照

\`\`\`dart
// theme/app_theme.dart
class AppColors {
  // 紫色系
  static const purple900 = Color(0xFF581C87);
  static const purple800 = Color(0xFF6B21A8);
  static const purple700 = Color(0xFF7E22CE);
  static const purple600 = Color(0xFF9333EA);
  static const purple500 = Color(0xFFA855F7);
  
  // 粉色系
  static const pink800 = Color(0xFF9F1239);
  static const pink500 = Color(0xFFEC4899);
  static const pink400 = Color(0xFFF472B6);
  static const pink300 = Color(0xFFF9A8D4);
  static const pink200 = Color(0xFFFBCFE8);
  
  // 橙色系
  static const orange700 = Color(0xFFC2410C);
  static const orange500 = Color(0xFFF97316);
  static const orange400 = Color(0xFFFB923C);
  
  // 黄色系
  static const yellow400 = Color(0xFFFACC15);
  static const yellow300 = Color(0xFFFDE047);
  static const yellow200 = Color(0xFFFEF08A);
  
  // 青色系
  static const cyan400 = Color(0xFF22D3EE);
  static const cyan300 = Color(0xFF67E8F9);
  
  // 绿色系
  static const green400 = Color(0xFF4ADE80);
  
  // 渐变色
  static const backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purple900, pink800, orange700],
  );
}
\`\`\`

---

## 完整代码示例

### 1. main.dart

\`\`\`dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/skill_universe_screen.dart';
import 'screens/ability_radar_screen.dart';
import 'screens/career_match_screen.dart';
import 'screens/ai_tutor_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const NexusMajorApp());
}

class NexusMajorApp extends StatelessWidget {
  const NexusMajorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'NexusMajor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'SF Pro Text', // 使用系统字体或自定义字体
      ),
      routerConfig: _router,
    );
  }
}

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/skill-universe',
      builder: (context, state) => const SkillUniverseScreen(),
    ),
    GoRoute(
      path: '/ability-radar',
      builder: (context, state) => const AbilityRadarScreen(),
    ),
    GoRoute(
      path: '/career-match',
      builder: (context, state) => const CareerMatchScreen(),
    ),
    GoRoute(
      path: '/ai-tutor',
      builder: (context, state) => const AITutorScreen(),
    ),
  ],
);
\`\`\`

### 2. widgets/mobile_layout.dart

\`\`\`dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import 'background_decorations.dart';

class MobileLayout extends StatefulWidget {
  final Widget child;
  final String currentPath;

  const MobileLayout({
    super.key,
    required this.child,
    required this.currentPath,
  });

  @override
  State<MobileLayout> createState() => _MobileLayoutState();
}

class _MobileLayoutState extends State<MobileLayout> with TickerProviderStateMixin {
  late AnimationController _navController;

  @override
  void initState() {
    super.initState();
    _navController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..forward();
  }

  @override
  void dispose() {
    _navController.dispose();
    super.dispose();
  }

  int _getCurrentIndex() {
    switch (widget.currentPath) {
      case '/':
        return 0;
      case '/skill-universe':
        return 1;
      case '/ability-radar':
        return 2;
      case '/career-match':
        return 3;
      case '/ai-tutor':
        return 4;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Stack(
          children: [
            // 背景装饰
            const BackgroundDecorations(),
            
            // 主要内容
            SafeArea(
              bottom: false,
              child: widget.child,
            ),
          ],
        ),
      ),
      
      // 底部导航栏
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: _navController,
              curve: Curves.easeOut,
            )),
            child: _buildBottomNav(),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    final currentIndex = _getCurrentIndex();
    
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.purple600, AppColors.pink500, AppColors.orange500],
        ),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple500.withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.purple900.withOpacity(0.9),
          borderRadius: BorderRadius.circular(36),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, '主页', 0, '/', currentIndex),
            _buildNavItem(Icons.auto_awesome, '技能树', 1, '/skill-universe', currentIndex),
            _buildNavItem(Icons.trending_up, '能力', 2, '/ability-radar', currentIndex),
            _buildNavItem(Icons.track_changes, '职业', 3, '/career-match', currentIndex),
            _buildNavItem(Icons.chat, '导师', 4, '/ai-tutor', currentIndex),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, String path, int currentIndex) {
    final isActive = index == currentIndex;
    
    return Expanded(
      child: GestureDetector(
        onTap: () => context.go(path),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: isActive
                ? const LinearGradient(
                    colors: [AppColors.yellow400, AppColors.orange400],
                  )
                : null,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isActive ? AppColors.purple900 : AppColors.yellow200,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? AppColors.purple900 : AppColors.yellow200,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
\`\`\`

### 3. widgets/gypsy_card.dart

\`\`\`dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GypsyCard extends StatefulWidget {
  final Widget child;
  final double delay;
  final EdgeInsets? padding;

  const GypsyCard({
    super.key,
    required this.child,
    this.delay = 0,
    this.padding,
  });

  @override
  State<GypsyCard> createState() => _GypsyCardState();
}

class _GypsyCardState extends State<GypsyCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _rotateAnimation = Tween<double>(begin: -0.02, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    // 延迟动画
    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Transform.rotate(
            angle: _rotateAnimation.value,
            child: Opacity(
              opacity: _opacityAnimation.value,
              child: child,
            ),
          ),
        );
      },
      child: Stack(
        children: [
          // 装饰角
          ..._buildCornerDecorations(),
          
          // 主卡片
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.purple800.withOpacity(0.9),
                  AppColors.pink800.withOpacity(0.9),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.yellow300.withOpacity(0.5),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.purple900.withOpacity(0.5),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                children: [
                  // 内部光晕
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.yellow300.withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  // 内容
                  Padding(
                    padding: widget.padding ?? EdgeInsets.zero,
                    child: widget.child,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCornerDecorations() {
    return [
      // 左上角
      Positioned(
        top: 0,
        left: 0,
        child: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.yellow300, width: 4),
              left: BorderSide(color: AppColors.yellow300, width: 4),
            ),
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(8)),
          ),
        ),
      ),
      // 右上角
      Positioned(
        top: 0,
        right: 0,
        child: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.yellow300, width: 4),
              right: BorderSide(color: AppColors.yellow300, width: 4),
            ),
            borderRadius: const BorderRadius.only(topRight: Radius.circular(8)),
          ),
        ),
      ),
      // 左下角
      Positioned(
        bottom: 0,
        left: 0,
        child: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.yellow300, width: 4),
              left: BorderSide(color: AppColors.yellow300, width: 4),
            ),
            borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(8)),
          ),
        ),
      ),
      // 右下角
      Positioned(
        bottom: 0,
        right: 0,
        child: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.yellow300, width: 4),
              right: BorderSide(color: AppColors.yellow300, width: 4),
            ),
            borderRadius: const BorderRadius.only(bottomRight: Radius.circular(8)),
          ),
        ),
      ),
    ];
  }
}
\`\`\`

### 4. widgets/background_decorations.dart

\`\`\`dart
import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/app_theme.dart';

class BackgroundDecorations extends StatefulWidget {
  const BackgroundDecorations({super.key});

  @override
  State<BackgroundDecorations> createState() => _BackgroundDecorationsState();
}

class _BackgroundDecorationsState extends State<BackgroundDecorations>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      3,
      (index) => AnimationController(
        vsync: this,
        duration: Duration(seconds: 10 + index * 5),
      )..repeat(),
    );
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 旋转的星星
        Positioned(
          top: 40,
          right: 40,
          child: AnimatedBuilder(
            animation: _controllers[0],
            builder: (context, child) {
              return Transform.rotate(
                angle: _controllers[0].value * 2 * math.pi,
                child: Transform.scale(
                  scale: 1.0 + math.sin(_controllers[0].value * 2 * math.pi) * 0.2,
                  child: const Icon(
                    Icons.star,
                    color: AppColors.yellow300,
                    size: 60,
                  ),
                ),
              );
            },
          ),
        ),

        // 浮动的圆形
        Positioned(
          top: 160,
          left: 20,
          child: AnimatedBuilder(
            animation: _controllers[1],
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  0,
                  math.sin(_controllers[1].value * 2 * math.pi) * -20,
                ),
                child: Opacity(
                  opacity: 0.3,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.cyan300,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // 旋转的六边形
        Positioned(
          bottom: 150,
          right: 30,
          child: AnimatedBuilder(
            animation: _controllers[2],
            builder: (context, child) {
              return Transform.rotate(
                angle: _controllers[2].value * 2 * math.pi,
                child: Transform.scale(
                  scale: 1.0 + math.sin(_controllers[2].value * 2 * math.pi) * 0.3,
                  child: const Icon(
                    Icons.hexagon_outlined,
                    color: AppColors.pink300,
                    size: 50,
                  ),
                ),
              );
            },
          ),
        ),

        // 闪烁的星星（多个）
        ...List.generate(8, (index) {
          final random = math.Random(index);
          return Positioned(
            left: random.nextDouble() * 400,
            top: random.nextDouble() * 800,
            child: _SparkleWidget(delay: index * 0.3),
          );
        }),
      ],
    );
  }
}

class _SparkleWidget extends StatefulWidget {
  final double delay;

  const _SparkleWidget({required this.delay});

  @override
  State<_SparkleWidget> createState() => _SparkleWidgetState();
}

class _SparkleWidgetState extends State<_SparkleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: const Text(
            '✨',
            style: TextStyle(fontSize: 20),
          ),
        );
      },
    );
  }
}
\`\`\`

### 5. screens/home_screen.dart（部分示例）

\`\`\`dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/mobile_layout.dart';
import '../widgets/gypsy_card.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _headerController;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MobileLayout(
      currentPath: '/',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24).copyWith(bottom: 120),
        child: Column(
          children: [
            // Header
            _buildHeader(),
            const SizedBox(height: 24),
            
            // Stats Cards
            _buildStatsCards(),
            const SizedBox(height: 24),
            
            // Today's Mission
            _buildTodayMission(),
            const SizedBox(height: 24),
            
            // Quick Actions
            _buildQuickActions(),
            const SizedBox(height: 24),
            
            // Motivational Quote
            _buildMotivationalQuote(),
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
            return Transform.rotate(
              angle: _headerController.value * 0.2 - 0.1,
              child: const Text('🌟', style: TextStyle(fontSize: 60)),
            );
          },
        ),
        const SizedBox(height: 8),
        const Text(
          'NexusMajor',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: AppColors.yellow300,
            shadows: [
              Shadow(
                color: Colors.black45,
                offset: Offset(2, 2),
                blurRadius: 4,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          '你的专业成长魔法书 ✨',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.pink200,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards() {
    final stats = [
      {'icon': Icons.star, 'value': '42', 'label': '已点亮节点', 'color': AppColors.yellow300},
      {'icon': Icons.bolt, 'value': '78%', 'label': '总体进度', 'color': AppColors.cyan300},
      {'icon': Icons.workspace_premium, 'value': '5级', 'label': '当前等级', 'color': AppColors.pink300},
    ];

    return Row(
      children: stats.asMap().entries.map((entry) {
        final index = entry.key;
        final stat = entry.value;
        
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 6,
              right: index == stats.length - 1 ? 0 : 6,
            ),
            child: GypsyCard(
              delay: index * 0.1,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(
                      stat['icon'] as IconData,
                      color: stat['color'] as Color,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      stat['value'] as String,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      stat['label'] as String,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.pink200,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTodayMission() {
    return GypsyCard(
      delay: 0.3,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.auto_awesome, color: AppColors.yellow300, size: 20),
                SizedBox(width: 8),
                Text(
                  '今日任务',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.yellow300,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildMissionItem('1', '完成数据结构练习', '还需 30 分钟', '🎯'),
            const SizedBox(height: 12),
            _buildMissionItem('2', '与AI导师对话', '巩固算法知识', '💬'),
          ],
        ),
      ),
    );
  }

  Widget _buildMissionItem(String number, String title, String subtitle, String emoji) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.purple700.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.yellow300.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.yellow400, AppColors.orange400],
              ),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: AppColors.purple900,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.pink200,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(emoji, style: const TextStyle(fontSize: 24)),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'title': '✨ 技能宇宙', 'subtitle': '探索你的知识星空', 'path': '/skill-universe'},
      {'title': '📊 能力雷达', 'subtitle': '查看五维能力图', 'path': '/ability-radar'},
      {'title': '🎯 职业匹配', 'subtitle': '找到最佳职业路径', 'path': '/career-match'},
      {'title': '🔮 AI导师', 'subtitle': '开启智慧对话', 'path': '/ai-tutor'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '快速入口',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: AppColors.yellow300,
            ),
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return GestureDetector(
              onTap: () => context.go(action['path'] as String),
              child: GypsyCard(
                delay: 0.4 + index * 0.1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        (action['title'] as String).split(' ')[0],
                        style: const TextStyle(fontSize: 32),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        (action['title'] as String).split(' ').skip(1).join(' '),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        action['subtitle'] as String,
                        style: const TextStyle(
                          color: AppColors.pink200,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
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

  Widget _buildMotivationalQuote() {
    return GypsyCard(
      delay: 0.8,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            Text('🔮', style: TextStyle(fontSize: 40)),
            SizedBox(height: 8),
            Text(
              '"每一次学习都是通往未来的魔法"',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4),
            Text(
              '— 今日箴言',
              style: TextStyle(
                color: AppColors.pink200,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
\`\`\`

---

## 动画实现对照

| React (Motion) | Flutter | 说明 |
|---------------|---------|------|
| \`animate={{ scale: [1, 1.2, 1] }}\` | \`AnimationController + Tween\` | 缩放动画 |
| \`whileHover={{ scale: 1.05 }}\` | \`GestureDetector + AnimatedContainer\` | 悬停效果 |
| \`whileTap={{ scale: 0.95 }}\` | \`InkWell + Transform.scale\` | 点击效果 |
| \`transition={{ duration: 0.3 }}\` | \`Duration(milliseconds: 300)\` | 动画时长 |
| \`initial={{ opacity: 0 }}\` | \`TweenAnimationBuilder\` | 初始状态 |

---

## 快速开始步骤

1. **创建Flutter项目**
   \`\`\`bash
   flutter create nexus_major
   cd nexus_major
   \`\`\`

2. **添加依赖**（见上方 pubspec.yaml）

3. **创建文件结构**（见上方项目结构）

4. **复制代码**
   - 从上面的示例中复制 main.dart
   - 创建 theme/app_theme.dart 并定义颜色
   - 创建各个 widgets 和 screens

5. **运行项目**
   \`\`\`bash
   flutter run
   \`\`\`

---

## 注意事项

1. **字体**：如果要使用自定义字体，在 pubspec.yaml 中添加：
   \`\`\`yaml
   fonts:
     - family: CustomFont
       fonts:
         - asset: fonts/CustomFont-Regular.ttf
         - asset: fonts/CustomFont-Bold.ttf
           weight: 700
   \`\`\`

2. **图标**：Flutter自带 Material Icons，也可以使用 lucide_icons 包

3. **状态管理**：示例使用 StatefulWidget，大型项目建议使用 Provider 或 Riverpod

4. **响应式**：使用 MediaQuery 和 LayoutBuilder 实现响应式设计

5. **雷达图**：使用 fl_chart 的 RadarChart widget（下一部分会详细说明）

---

继续查看其他页面的完整实现，请告诉我您最想先看到哪个页面的Flutter代码！
