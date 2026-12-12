Recipe Explorer App

A Flutter mobile application that helps users discover, search, and save recipes from around the world using TheMealDB API.

Student Information

- Name: Tamang Abinash
- Student Number: 2024691097
- Course: Mobile App Development
- App Name: Recipe Explorer

Features

- Home: Browse food categories with images and names.
- Meal List: Explore recipes in each category.
- Recipe Details: View recipe images, category, country, ingredients, measurements, and cooking instructions.
- Search: Search for recipes by name.
- Favorites: Save and remove favorite recipes.
- Persistent Storage: Favorites remain saved after restarting the application.
- Bottom Navigation: Navigate between Home, Search, and Favorites.
- Error Handling: Loading indicators, error messages, and retry options.

Technologies Used

- Flutter 3.50.2 (stable)
- Dart 3.14.2
- TheMealDB API
- HTTP package
- Shared Preferences

API

Recipe data is provided by "TheMealDB" (https://www.themealdb.com/api.php).

Project Structure

lib/
├── models/
│ ├── category.dart
│ └── meal.dart
├── screens/
│ ├── home_screen.dart
│ ├── meal_list_screen.dart
│ ├── meal_detail_screen.dart
│ ├── search_screen.dart
│ └── favorites_screen.dart
├── services/
│ ├── meal_api.dart
│ └── favorites_storage.dart
├── widgets/
│ └── meal_card.dart
└── main.dart

Installation and Running

1. Clone this repository.
2. Open the project folder in VS Code.
3. Install dependencies:

flutter pub get

4. Run the application:

flutter run

## Screenshots

### Home Screen
![Home Screen](screenshots/home.png)

### Recipe Details
![Recipe Details Part 1](screenshots/recipe-details(1).png)
![Recipe Details Part 2](screenshots/recipe-details(2).png)

### Search
![Search](screenshots/search.png)

### Favorites
![Favorites](screenshots/favorites.png)

Student Project

Developed as a final project using Flutter and Dart.