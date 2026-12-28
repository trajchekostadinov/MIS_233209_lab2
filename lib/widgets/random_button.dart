import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../screens/recipe_screen.dart';
import '../services/api_service.dart';

class RandomButton extends StatefulWidget {
  const RandomButton({super.key});

  @override
  State<RandomButton> createState() => _RandomButtonState();
}

class _RandomButtonState extends State<RandomButton> {
  final _api = ApiService();
  late Future<Recipe> _recipe = _api.getRandomRecipe();

   Future<void> _open() async {
    final current = _recipe;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecipeScreen(
          load: () => current.catchError((_) => _api.getRandomRecipe()),
        ),
      ),
    );
    // Корисникот се вратил назад: подготви ново јадење.
    if (mounted) {
      setState(() => _recipe = _api.getRandomRecipe());
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Random recipe of the day',
      onPressed: _open,
      icon: ClipOval(
        child: SizedBox.square(
          dimension: 36,
          child: Stack(
            fit: StackFit.expand,
            children: [
              FutureBuilder<Recipe>(
                future: _recipe,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const ColoredBox(color: Colors.grey);
                  }
                  return ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Image.network(snapshot.data!.image,
                        fit: BoxFit.cover),
                  );
                },
              ),
              const ColoredBox(color: Colors.black26),
              const Center(
                child: Text(
                  '?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}