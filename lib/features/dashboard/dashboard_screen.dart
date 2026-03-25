import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/dashboard/dashboard_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../models/daily_macros.dart';
import '../profile/profile_screen.dart';
import '../streaks/streaks_screen.dart';
import '../navigation/main_nav_scaffold.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              },
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.surfaceContainer,
                child: Icon(Icons.person, color: AppColors.slateText, size: 20),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'FORMA',
              style: TextStyle(
                color: AppColors.slateText,
                fontWeight: FontWeight.w900,
                fontSize: 20,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StreaksScreen()),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_fire_department, color: AppColors.orange, size: 20),
                  const SizedBox(width: 4),
                  const Text(
                    '14',
                    style: TextStyle(color: AppColors.orange, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is DashboardLoaded) {
            return _buildContent(context, state.macros);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, DailyMacros macros) {
    const int calorieTarget = 2500;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Main Gauge Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.surfaceContainer),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildGaugeStat('8,241', 'STEPS'),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 140,
                          height: 140,
                          child: CustomPaint(
                            painter: GradientCircularPainter(
                              progress: macros.caloriesConsumed / calorieTarget,
                              gradientColors: [
                                AppColors.primaryBlue.withOpacity(0.3),
                                AppColors.primaryBlue,
                              ],
                              backgroundColor: AppColors.surfaceContainer,
                              strokeWidth: 12,
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${macros.caloriesRemaining(calorieTarget)}',
                              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.slateText),
                            ),
                            const Text('KCAL LEFT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondaryText)),
                          ],
                        ),
                      ],
                    ),
                    _buildGaugeStat('${macros.caloriesBurned}', 'BURNT'),
                  ],
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {
                    MainNavScaffold.of(context)?.setIndex(2);
                  },
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Track Food'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(160, 48),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Macros Section
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.surfaceContainer),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NUTRITION MACROS',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.secondaryText, letterSpacing: 0.5),
                ),
                const SizedBox(height: 24),
                _buildMacroRow('Protein', macros.protein, 200, AppColors.primaryBlue),
                const SizedBox(height: 20),
                _buildMacroRow('Carbs', macros.carbs, 460, Colors.lightBlue),
                const SizedBox(height: 20),
                _buildMacroRow('Fats', macros.fats, 87, Colors.blue.shade200),
                const SizedBox(height: 20),
                _buildMacroRow('Fiber', macros.fiber, 35, Colors.blue.shade700),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Activity Items
          _buildActivityCard(Icons.directions_walk, 'STEPS', '8,241 / 10k', Icons.sync),
          _buildActivityCard(Icons.monitor_weight_outlined, 'WEIGHT', '74.2 kg', Icons.add),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildGaugeStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondaryText)),
      ],
    );
  }

  Widget _buildMacroRow(String label, double current, double target, Color color) {
    final double percentage = (current / target).clamp(0.0, 1.0);
    // Use the base color with intensity from 0.4 to 1.0 based on percentage consumed
    final Color dynamicColor = color.withOpacity(0.4 + (percentage * 0.6));

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(color: AppColors.slateText, fontSize: 13),
                      children: [
                        TextSpan(text: '${current.toInt()}g', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                        TextSpan(text: ' / ${target.toInt()}g', style: const TextStyle(color: AppColors.secondaryText)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: current / target,
                  minHeight: 8,
                  backgroundColor: AppColors.surfaceContainer,
                  valueColor: AlwaysStoppedAnimation<Color>(dynamicColor),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivityCard(IconData icon, String title, String value, IconData actionIcon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceContainer),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryBlue),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.secondaryText)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(actionIcon, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }
}

class GradientCircularPainter extends CustomPainter {
  final double progress;
  final List<Color> gradientColors;
  final Color backgroundColor;
  final double strokeWidth;

  GradientCircularPainter({
    required this.progress,
    required this.gradientColors,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Draw background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc with gradient
    final gradientPaint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: gradientColors,
        stops: const [0.0, 1.0],
        startAngle: -3.14159 / 2,
        endAngle: (3.14159 * 2) - (3.14159 / 2),
        transform: GradientRotation(-3.14159 / 2),
      ).createShader(rect);

    canvas.drawArc(
      rect,
      -3.14159 / 2,
      3.14159 * 2 * progress,
      false,
      gradientPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
