import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Meal>> favoriteMeals;

  @override
  void initState() {
    super.initState();
    favoriteMeals = loadFavorites();
  }

  Future<List<Meal>> loadFavorites() async {
    final ids = await FavoritesStorage.getFavorites();

    final results = await Future.wait(
      ids.map((id) => MealApi().fetchMealDetails(id)),
    );

    return results;
  }

  Future<void> removeFavorite(String id) async {
    await FavoritesStorage.removeFavorite(id);

    if (!mounted) return;

    setState(() {
      favoriteMeals = loadFavorites();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Removed from favorites'),
      ),
    );
  }

  Future<void> refreshFavorites() async {
    setState(() {
      favoriteMeals = loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        backgroundColor: Colors.orange,
      ),
      body: FutureBuilder<List<Meal>>(
        future: favoriteMeals,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Unable to load favorites.'),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: refreshFavorites,
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            );
          }

          final meals = snapshot.data ?? [];

          if (meals.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 75,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'No favorite recipes yet!',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 5),
                  Text('Save your favourite meals here.'),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: refreshFavorites,
            child: ListView.builder(
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: Image.network(
                      meal.imageUrl,
                      width: 65,
                      height: 65,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.restaurant);
                      },
                    ),
                    title: Text(meal.name),
                    subtitle: Text(meal.category),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      onPressed: () => removeFavorite(meal.id),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MealDetailScreen(meal: meal),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}