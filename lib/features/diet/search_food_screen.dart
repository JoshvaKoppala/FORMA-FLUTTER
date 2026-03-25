import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/food/food_bloc.dart';
import '../../models/food_item.dart';
import '../../core/constants/app_colors.dart';

class SearchFoodScreen extends StatelessWidget {
  const SearchFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ADD FOOD'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              autofocus: true,
              onChanged: (query) {
                context.read<FoodBloc>().add(SearchFoodRequested(query));
              },
              decoration: InputDecoration(
                hintText: 'Search 1,000,000+ foods...',
                prefixIcon: const Icon(Icons.search),
                fillColor: AppColors.surfaceContainer,
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<FoodBloc, FoodState>(
        builder: (context, state) {
          if (state is FoodLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is FoodSearchSuccess) {
            if (state.results.isEmpty) {
              return const Center(child: Text('No foods found. Try another search.'));
            }
            return ListView.separated(
              itemCount: state.results.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final food = state.results[index];
                return ListTile(
                  title: Text(food.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${food.brand} • ${food.calories.toInt()} kcal per ${food.servingSize}'),
                  trailing: const Icon(Icons.add_circle_outline, color: AppColors.primaryBlue),
                  onTap: () {
                    context.read<FoodBloc>().add(LogFoodRequested(food, 1.0));
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added ${food.name} to your diary')),
                    );
                  },
                );
              },
            );
          }
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.search, size: 64, color: AppColors.outline),
                const SizedBox(height: 16),
                const Text('Start typing to find food', style: TextStyle(color: AppColors.secondaryText)),
              ],
            ),
          );
        },
      ),
    );
  }
}
