import 'package:flutter/material.dart';
import 'package:food_delivery/models/food_model.dart';

class FavoriteItem extends StatelessWidget {
  final FoodModel item;
  final bool isLandscape;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const FavoriteItem({
    super.key,
    required this.item,
    required this.isLandscape,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return InkWell(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: size.height * 0.01,
            horizontal: size.width * 0.03,
          ),
          child: LayoutBuilder(
            builder: (context, constrains) => Row(
              children: [
                Image.network(
                  item.imgUrl,
                  height: isLandscape ? size.height * 0.2 : size.height * 0.1,
                  width: constrains.maxWidth * 0.27,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: constrains.maxWidth * 0.05),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: constrains.maxWidth * 0.4,
                        child: FittedBox(
                          child: Text(
                            item.name,
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium!
                                .copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ),
                      Text(
                        '\$ ${item.price}',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                              color: Theme.of(context).colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onRemove,
                  icon: Icon(
                    Icons.favorite,
                    size: isLandscape
                        ? constrains.maxWidth * 0.065
                        : constrains.maxWidth * 0.095,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
