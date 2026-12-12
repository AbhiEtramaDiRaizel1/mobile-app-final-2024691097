import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // Fetch all food categories
  Future<List<Category>> fetchCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);
    final List list = data['categories'];

    return list
        .map((json) => Category.fromJson(json))
        .toList();
  }

  // Fetch meals belonging to a category
  Future<List<Meal>> fetchMealsByCategory(
      String category) async {
    final uri = Uri.parse('$baseUrl/filter.php')
        .replace(queryParameters: {'c': category});

    return _fetchMeals(uri);
  }

  // Fetch complete details of one meal
  Future<Meal> fetchMealDetails(String id) async {
    final uri = Uri.parse('$baseUrl/lookup.php')
        .replace(queryParameters: {'i': id});

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }

    final data = jsonDecode(response.body);
    final List meals = data['meals'] ?? [];

    if (meals.isEmpty) {
      throw Exception('Meal not found');
    }

    return Meal.fromJson(meals.first);
  }

  // Search meals by name
  Future<List<Meal>> searchMeals(String query) async {
    if (query.trim().isEmpty) {
      return [];
    }

    final uri = Uri.parse('$baseUrl/search.php')
        .replace(queryParameters: {'s': query});

    return _fetchMeals(uri);
  }

  // Common method for fetching meal lists
  Future<List<Meal>> _fetchMeals(Uri uri) async {
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);
    final List meals = data['meals'] ?? [];

    return meals
        .map((json) => Meal.fromJson(json))
        .toList();
  }
}