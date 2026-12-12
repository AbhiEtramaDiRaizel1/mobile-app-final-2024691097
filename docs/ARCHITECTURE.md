# Recipe Explorer - Project Architecture

## Overview
Recipe Explorer is a Flutter application that retrieves
recipe information from TheMealDB API.

## Project Organization

- models: Defines Category and Meal data models.
- screens: Contains the application's user interface.
- services: Handles API requests and local favorite storage.
- widgets: Contains reusable UI components.
- assets: Stores application images.
- screenshots: Contains application screenshots.

## Application Data Flow

1. The user opens a screen.
2. The screen requests data from the service layer.
3. MealApi communicates with TheMealDB API.
4. JSON responses are converted into model objects.
5. Flutter displays the retrieved information.

## Favorites Storage

Shared Preferences stores favorite recipe IDs locally.
The application retrieves these IDs to restore favorites
when the user opens the application again.

## Navigation

The application provides three main navigation sections:
- Home
- Search
- Favorites

## Technologies

- Flutter
- Dart
- HTTP
- Shared Preferences
- TheMealDB API