import 'package:flutter/material.dart';
import '../models/meal_summary.dart';
import '../services/meal_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/meal_card.dart';

class MealListScreen extends StatefulWidget {
  const MealListScreen({super.key, required this.category});
  final String category;

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final _api = MealApiService();
  late Future<List<MealSummary>> _meals;

  @override
  void initState() {
    super.initState();
    _meals = _api.fetchMeals(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Back',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, size: 22),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.surfaceColor,
                      side: const BorderSide(color: AppColors.outlineColor),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppRadius.control),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.cardGap),
                  Expanded(
                    child: Text(widget.category,
                        style: Theme.of(context).textTheme.headlineLarge),
                  ),
                ],
              ),
            ),
            Expanded(child: _grid()),
          ],
        ),
      ),
    );
  }

  Widget _grid() => FutureBuilder<List<MealSummary>>(
        future: _meals,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: FilledButton(
                onPressed: () => setState(() {
                  _meals = _api.fetchMeals(widget.category);
                }),
                child: const Text('Could not load. Try again'),
              ),
            );
          }
          final meals = snapshot.data!;
          if (meals.isEmpty) {
            return const Center(child: Text('No meals found.'));
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.cardGap,
              mainAxisSpacing: AppSpacing.cardGap,
              childAspectRatio: 169 / 191,
            ),
            itemCount: meals.length,
            itemBuilder: (context, i) => MealCard(
              meal: meals[i],
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Detail page comes next')),
              ),
            ),
          );
        },
      );
}