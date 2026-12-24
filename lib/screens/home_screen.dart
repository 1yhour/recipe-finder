import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/meal_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/category_card.dart';
import 'package:first_mobile_app/screens/meal_list_screen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onSearchTap});
  final VoidCallback onSearchTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _api = MealApiService();
  late Future<List<Category>> _categories;

  @override
  void initState() {
    super.initState();
    _categories = _api.fetchCategories(); // fetch once, not on every build
  }

  void _retry() {
    setState(() {
      _categories = _api.fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          AppSpacing.lg,
          AppSpacing.page,
          AppSpacing.lg,
        ),
        children: [
          Text('What are we\ncooking today?', style: text.headlineLarge),
          const SizedBox(height: AppSpacing.md),
          TextField(
            readOnly: true,
            onTap: widget.onSearchTap,
            decoration: const InputDecoration(
              hintText: 'Search meals',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('Categories', style: text.titleLarge),
          const SizedBox(height: AppSpacing.cardGap),
          FutureBuilder<List<Category>>(
            future: _categories,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Column(
                  children: [
                    const Text('Could not load categories.'),
                    const SizedBox(height: AppSpacing.sm),
                    FilledButton(
                      onPressed: _retry,
                      child: const Text('Try again'),
                    ),
                  ],
                );
              }
              final items = snapshot.data!;
              if (items.isEmpty) return const Text('No categories found.');

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.cardGap,
                  mainAxisSpacing: AppSpacing.cardGap,
                  childAspectRatio: 169 / 175, // card size in Figma
                ),
                itemCount: items.length,
                itemBuilder: (context, i) => CategoryCard(
                  category: items[i],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MealListScreen(
                        category: items[i].name,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
