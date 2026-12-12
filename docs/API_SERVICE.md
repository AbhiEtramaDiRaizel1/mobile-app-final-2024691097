# API Service Documentation

## Overview
The application uses the MealApi service to communicate
with TheMealDB API.

## Main Responsibilities

- Send HTTP requests to TheMealDB.
- Retrieve recipe categories.
- Retrieve meals by category.
- Search meals by name.
- Retrieve detailed meal information.
- Process API responses for use by the application.

## Data Handling

The API returns data in JSON format.
The Category and Meal model classes convert
the retrieved JSON data into Dart objects.

## Error Handling

The application handles loading and request failures
through its screens, displaying appropriate messages
and retry options.

## Dependencies

- http package
- Flutter
- Dart
- TheMealDB API