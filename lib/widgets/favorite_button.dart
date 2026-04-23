import 'package:flutter/material.dart';

import '../models/food_model.dart';
import 'icon_container.dart';

class FavoriteButton extends StatefulWidget {
  final int foodIndex;
  final double size;
  const FavoriteButton({
    super.key,
    required this.foodIndex,
    required this.size,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  @override
  Widget build(BuildContext context) {
    return IconContainer(
        size: 38,
        icon: Icon(
          food[widget.foodIndex].isFavorite == true
              ? Icons.favorite
              : Icons.favorite_border,
          color: Theme.of(context).colorScheme.onPrimary,
          size: widget.size,
        ),
        onIconPressed: () {
          setState(() {
            food[widget.foodIndex] = food[widget.foodIndex]
                .copyWith(isFavorite: !food[widget.foodIndex].isFavorite);
          });
        });
  }
}
