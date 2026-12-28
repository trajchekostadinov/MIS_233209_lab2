import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/search_field.dart';
import 'meals_screen.dart';
import '../widgets/random_button.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late final Future<List<Category>> _future = ApiService().getCategories();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
       actions: const [RandomButton()],
      ),
      body: Column(
        children: [
          SearchField(
            hint: 'Search categories',
            onChanged: (value) => setState(() => _query = value.toLowerCase()),
          ),
          Expanded(
            child: FutureBuilder<List<Category>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(
                      child: Text('Cannot load, check network connection'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snapshot.data!
                    .where((c) => c.name.toLowerCase().contains(_query))
                    .toList();
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, i) => CategoryCard(
                    category: items[i],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MealsScreen(category: items[i].name),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
