import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_model.dart';
import 'package:food_delivery/pages/food_details.dart';
import 'package:food_delivery/utilities/app_assets.dart';
import 'package:food_delivery/widgets/favorite_item.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  Widget favoriteEmptyState(bool isLandscape, Size size) {
    return Center(
      child: Column(
        children: [
          Image.asset(
            AppAssets.emptyFavorite,
            height: isLandscape ? size.height * 0.4 : size.height * 0.4,
          ),
          Text(
            'You have no favorite food yet',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final List<FoodModel> favoriteFood =
        food.where((foodItem) => foodItem.isFavorite == true).toList();
    if (favoriteFood.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: size.height * 0.07),
        child: favoriteEmptyState(isLandscape, size),
      );
    }
    return Padding(
        padding: EdgeInsets.symmetric(
            vertical: size.height * 0.02, horizontal: size.width * 0.03),
        child: ListView.builder(
          itemCount: favoriteFood.length,
          itemBuilder: (context, index) {
            final targetedItem = favoriteFood[index];
            final int targetedIndex = food.indexOf(targetedItem);
            return FavoriteItem(
              item: targetedItem,
              isLandscape: isLandscape,
              onTap: () {
                Navigator.of(context)
                    .pushNamed(FoodDetails.routeName, arguments: targetedIndex);
              },
              onRemove: () {
                setState(() {
                  food[targetedIndex] =
                      food[targetedIndex].copyWith(isFavorite: false);
                });
              },
            );
          },
        ));
  }
}
