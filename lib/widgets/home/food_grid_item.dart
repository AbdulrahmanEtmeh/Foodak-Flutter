import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_model.dart';
import 'package:food_delivery/widgets/favorite_button.dart';

class FoodGridItem extends StatelessWidget {
  final int foodIndex;
  const FoodGridItem({super.key, required this.foodIndex});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size.height * 0.02),
      ),
      child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: size.height * 0.02, horizontal: size.width * 0.02),
          child: LayoutBuilder(
            // The total max height of all items is =< 1 (%100)
            builder: (context, constraints) => Column(
              children: [
                Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Image.network(
                      food[foodIndex].imgUrl,
                      height: constraints.maxHeight * 0.54,
                      width: constraints.maxWidth * 0.7,
                    ),
                    Align(
                        alignment: Alignment.topRight,
                        child: FavoriteButton(
                          foodIndex: foodIndex,
                          size: constraints.maxHeight * 0.14,
                        ))
                  ],
                ),
                SizedBox(height: constraints.maxHeight * 0.05),
                SizedBox(
                  height: constraints.maxHeight * 0.2,
                  child: FittedBox(
                    child: Text(
                      food[foodIndex].name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ),
                SizedBox(height: constraints.maxHeight * 0.03),
                SizedBox(
                  height: constraints.maxHeight * 0.18,
                  child: FittedBox(
                    child: Text(
                      '\$ ${food[foodIndex].price}',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
