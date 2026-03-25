import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'search_food_screen.dart';
import '../navigation/main_nav_scaffold.dart';

class TrackFoodScreen extends StatelessWidget {
  const TrackFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.slateText),
          onPressed: () {
            MainNavScaffold.of(context)?.setIndex(0);
          },
        ),
        title: const Text(
          'YOUR DIET',
          style: TextStyle(
            color: AppColors.slateText,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            letterSpacing: 0.5,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchFoodScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppColors.secondaryText, size: 20),
                    SizedBox(width: 12),
                    Text('Search food or scan barcode...', style: TextStyle(color: AppColors.secondaryText)),
                    Spacer(),
                    Icon(Icons.qr_code_scanner, color: AppColors.primaryBlue, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildMealCard(context, 'BREAKFAST', '420 kcal', [
            _buildFoodItem('Greek Yogurt', '150g • 120 kcal'),
            _buildFoodItem('Honey', '1 tbsp • 60 kcal'),
            _buildFoodItem('Granola', '40g • 200 kcal'),
          ]),
          const SizedBox(height: 20),
          _buildMealCard(context, 'LUNCH', '650 kcal', [
            _buildFoodItem('Chicken Breast', '200g • 330 kcal'),
            _buildFoodItem('Brown Rice', '150g • 210 kcal'),
            _buildFoodItem('Broccoli', '100g • 35 kcal'),
          ]),
          const SizedBox(height: 20),
          _buildMealCard(context, 'SNACKS', '280 kcal', []),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SearchFoodScreen()),
          );
        },
        backgroundColor: AppColors.primaryBlue,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Log Food', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildMealCard(BuildContext context, String title, String totalKcal, List<Widget> items) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.secondaryText, letterSpacing: 0.5),
              ),
              Text(
                totalKcal,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primaryBlue),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24.0),
              child: Center(child: Text('No entries yet', style: TextStyle(color: AppColors.secondaryText, fontSize: 13))),
            )
          else
            ...items,
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_circle_outline, size: 18),
            label: const Text('Add Item', style: TextStyle(fontWeight: FontWeight.bold)),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryBlue,
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItem(String name, String details) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(details, style: const TextStyle(color: AppColors.secondaryText, fontSize: 12)),
            ],
          ),
          const Icon(Icons.chevron_right, color: AppColors.outline, size: 20),
        ],
      ),
    );
  }
}
