import 'package:flutter/material.dart';
import '../models/meal_summary.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';

class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, required this.onTap});

  final MealSummary meal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    meal.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.restaurant),
                  ),
                  Positioned(top: 8, right: 8, child: _heart()),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.cardGap),
              child: SizedBox(
                height: MediaQuery.textScalerOf(context).scale(40), // 2 lines
                child: Text(
                  meal.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heart() => ListenableBuilder(
        listenable: favorites,
        builder: (context, _) {
          final saved = favorites.isFavorite(meal.id);
          return IconButton(
            tooltip: saved ? 'Remove from favorites' : 'Save to favorites',
            onPressed: () => favorites.toggle(meal),
            icon: Icon(saved ? Icons.favorite : Icons.favorite_border,
                size: 20),
            style: IconButton.styleFrom(
              backgroundColor:
                  saved ? AppColors.onPrimaryContainerColor : AppColors.surfaceColor,
              foregroundColor:
                  saved ? AppColors.primaryColor : AppColors.onSurfaceColor,
              side: const BorderSide(color: AppColors.outlineColor),
            ),
          );
        },
      );
}