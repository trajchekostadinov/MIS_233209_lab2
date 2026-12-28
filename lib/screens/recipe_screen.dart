import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/recipe.dart';

class RecipeScreen extends StatefulWidget {
  final Future<Recipe> Function() load;

  const RecipeScreen({super.key, required this.load});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  late final Future<Recipe> _future = widget.load();

  Future<void> _openYoutube(String url) async {
    final opened = await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Линкот не може да се отвори.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Рецепт')),
      body: FutureBuilder<Recipe>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
                child: Text('Не може да се вчита. Проверете интернет.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final recipe = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Image.network(recipe.image, height: 260, fit: BoxFit.cover),
              const SizedBox(height: 16),
              Text(recipe.name, style: styles.headlineSmall),
              const SizedBox(height: 16),
              Text('Состојки', style: styles.titleLarge),
              for (final item in recipe.ingredients) Text('• $item'),
              const SizedBox(height: 16),
              Text('Инструкции', style: styles.titleLarge),
              Text(recipe.instructions),
              if (recipe.youtube.isNotEmpty) ...[
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => _openYoutube(recipe.youtube),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Гледај на YouTube'),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
