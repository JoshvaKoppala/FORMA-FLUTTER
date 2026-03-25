import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class StreaksScreen extends StatelessWidget {
  const StreaksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.slateText),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'YOUR STREAKS',
          style: TextStyle(
            color: AppColors.slateText,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Main Streak Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                gradient: const RadialGradient(
                  center: Alignment.center,
                  radius: 1.2,
                  colors: [
                    Color(0xFFFFF7ED),
                    Colors.white,
                  ],
                ),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: AppColors.orange.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  const Icon(Icons.local_fire_department, color: AppColors.orange, size: 80),
                  const SizedBox(height: 16),
                  const Text(
                    '14',
                    style: TextStyle(fontSize: 72, fontWeight: FontWeight.w900, color: AppColors.slateText),
                  ),
                  const Text(
                    'DAYS STREAK',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.orange, letterSpacing: 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Weekly View
            _buildSectionHeader('LAST 7 DAYS'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDayItem('M', true),
                _buildDayItem('T', true),
                _buildDayItem('W', true),
                _buildDayItem('T', true),
                _buildDayItem('F', true),
                _buildDayItem('S', true),
                _buildDayItem('S', false),
              ],
            ),
            const SizedBox(height: 40),
            // Stats Row
            Row(
              children: [
                Expanded(child: _buildStatBox('Best Streak', '28 Days')),
                const SizedBox(width: 16),
                Expanded(child: _buildStatBox('Total Active', '142 Days')),
              ],
            ),
            const SizedBox(height: 40),
            // Motivation Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer.withOpacity(0.5),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Row(
                children: [
                  Icon(Icons.auto_awesome, color: AppColors.primaryBlue),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'You\'re doing great! Only 14 more days to beat your personal best.',
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.slateText),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.secondaryText, letterSpacing: 1),
      ),
    );
  }

  Widget _buildDayItem(String day, bool completed) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: completed ? AppColors.orange : AppColors.surfaceContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            completed ? Icons.check : Icons.close,
            size: 20,
            color: completed ? Colors.white : AppColors.outline,
          ),
        ),
        const SizedBox(height: 8),
        Text(day, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.secondaryText)),
      ],
    );
  }

  Widget _buildStatBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.surfaceContainer),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.secondaryText)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.slateText)),
        ],
      ),
    );
  }
}
