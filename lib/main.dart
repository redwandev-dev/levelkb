import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:levelkb/rep/recipe.dart';
import 'package:levelkb/rep_data/recipe_data.dart';

import 'recipe.dart';
import 'package:levelkb/recipe_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Recipes',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const RecipeScreen(),
    );
  }
}

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({super.key});

  List<Recipe> getRecipes() {
    final data = jsonDecode(recipeJson);

    return (data["recipes"] as List)
        .map((e) => Recipe.fromJson(e))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final recipes = getRecipes();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Recipes"),
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];

          return ListTile(
            leading: const Icon(
              Icons.restaurant_menu,
              color: Colors.grey,
            ),
            title: Text(
              recipe.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            subtitle: Text(recipe.description),
          );
        },
      ),
    );
  }
}