# Foodak - Food Delivery UI App

Foodak is a Flutter food ordering UI app that demonstrates a complete browsing flow: category filtering, product details, favorite management, and profile view.

This project is focused on building a clean and responsive mobile interface with reusable widgets and simple local state management.

## Highlights

- Home page with category chips and grid-based food cards
- Category filtering (tap a category to show only related items)
- Product details screen with quantity counter
- Live price updates based on selected quantity
- Favorite toggle from home cards and details page
- Favorites screen with remove-from-favorites action
- Empty-state UI when no favorites exist
- Profile page with responsive portrait/landscape layouts
- Bottom navigation across Home, Favorite, and Profile tabs

## Tech Stack

- Flutter
- Dart
- Material Design
- Local in-memory data models (no backend)

## Screenshots

| Home                                            | Details                                               |
| ----------------------------------------------- | ----------------------------------------------------- |
| ![Home Screen](assets/images/screens/home.jpeg) | ![Details Screen](assets/images/screens/details.jpeg) |

| Favorites                                               | Profile                                               |
| ------------------------------------------------------- | ----------------------------------------------------- |
| ![Favorite Screen](assets/images/screens/favorite.jpeg) | ![Profile Screen](assets/images/screens/profile.jpeg) |

## Project Structure

```text
lib/
	models/
		category_model.dart
		food_model.dart
	pages/
		bottom_navbar.dart
		home_page.dart
		food_details.dart
		favorite_page.dart
		profile_page.dart
	widgets/
		favorite_button.dart
		favorite_item.dart
		icon_container.dart
		profile_list_tile.dart
		home/
			category_item.dart
			food_grid_item.dart
		food_details/
			counter_section.dart
			custom_back_button.dart
			item_property.dart
			properties_section.dart
	utilities/
		app_assets.dart
	main.dart
```

## Run Locally

### Prerequisites

- Flutter SDK installed
- A device/emulator configured

### Steps

1. Clone the repository.
2. Open the project folder.
3. Install dependencies:

```bash
flutter pub get
```

4. Run the app:

```bash
flutter run
```

## Notes

- Product and category data are currently static in local model files.
- Favorites are stored in memory for the current session only.
- Network images are loaded directly from URLs in the model list.

## Future Improvements

- Integrate a backend/API and persistence layer
- Add cart management and checkout logic
- Add search and sorting options
- Add unit and widget tests for key flows
