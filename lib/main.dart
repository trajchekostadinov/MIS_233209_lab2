import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';

void main() => runApp(const RecipeApp());

const _gradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFFFE0B2), Color(0xFFFFB74D), Color(0xFFF57C00)],
);

// Секој екран добива gradient позадина.
class GradientTransitions extends PageTransitionsBuilder {
  const GradientTransitions();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return const FadeUpwardsPageTransitionsBuilder().buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      DecoratedBox(
        decoration: const BoxDecoration(gradient: _gradient),
        child: child,
      ),
    );
  }
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = ColorScheme.fromSeed(seedColor: Colors.orange)
        .copyWith(shadow: Colors.transparent);

    return MaterialApp(
      title: 'Recipes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colors,
        shadowColor: Colors.transparent,
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Color(0xFFFFF3E0),
        ),
        snackBarTheme: const SnackBarThemeData(elevation: 0),
        pageTransitionsTheme: PageTransitionsTheme(
          builders: {
            for (final platform in TargetPlatform.values)
              platform: const GradientTransitions(),
          },
        ),
      ),
      home: const CategoriesScreen(),
    );
  }
}