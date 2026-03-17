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
  late final AnimationController _navController;
  late final AnimationController _jumpController;
  late final Animation<double> _jumpAnimation;

  @override
  void initState() {
    super.initState();
    _navController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();

    _jumpController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _jumpAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _jumpController,
        curve: Curves.elasticOut,
      ),
    );
  }

  @override
  void dispose() {
    _navController.dispose();
    _jumpController.dispose();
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
    final currentIndex = _getCurrentIndex();
    final screenWidth = MediaQuery.of(context).size.width;
    final navBarWidth = screenWidth - 48; // 24 padding on each side
    final itemWidth = navBarWidth / 5;
    final indicatorWidth = itemWidth * 0.7;

    return Scaffold(
      backgroundColor: Colors.transparent, // Ensure scaffold itself is transparent
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Stack(
          children: [
            const BackgroundDecorations(),
            // Main content with padding at the bottom to avoid the nav bar
            SafeArea(
              bottom: false, // We will handle bottom safe area manually
              child: Padding(
                padding: const EdgeInsets.only(bottom: 100.0),
                child: widget.child,
              ),
            ),
            // Floating Navigation Bar
            Positioned(
              bottom: 32, // Adjust vertical position
              left: 24,
              right: 24,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 1),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: _navController,
                  curve: Curves.easeOut,
                )),
                child: Container(
                  height: 68, // Fixed height for the nav bar
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(36),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.yellow400.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.purple900.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(36),
                      border: Border.all(color: AppColors.purple500.withOpacity(0.5)),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Animated jumping indicator
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOutCubic,
                          left: (itemWidth * currentIndex) + (itemWidth - indicatorWidth) / 2,
                          top: 4,
                          child: AnimatedBuilder(
                            animation: _jumpAnimation,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, -_jumpAnimation.value * 10),
                                child: child,
                              );
                            },
                            child: Container(
                              width: indicatorWidth,
                              height: 36,
                              decoration: BoxDecoration(
                                color: AppColors.yellow400.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: AppColors.yellow400, width: 1.5),
                              ),
                            ),
                          ),
                        ),
                        // Nav items
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildNavItem(Icons.home, '主页', 0, '/', currentIndex),
                            _buildNavItem(Icons.auto_awesome, '技能树', 1, '/skill-universe', currentIndex),
                            _buildNavItem(Icons.trending_up, '能力', 2, '/ability-radar', currentIndex),
                            _buildNavItem(Icons.track_changes, '职业', 3, '/career-match', currentIndex),
                            _buildNavItem(Icons.chat, '导师', 4, '/ai-tutor', currentIndex),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, String path, int currentIndex) {
    final isActive = index == currentIndex;
    
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (currentIndex != index) {
            _jumpController.forward(from: 0.0);
          }
          context.go(path);
        },
        behavior: HitTestBehavior.opaque,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: isActive ? -8.0 : 0.0),
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, value),
              child: child,
            );
          },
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
      ),
    );
  }
}
