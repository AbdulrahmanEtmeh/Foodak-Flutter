import 'package:flutter/material.dart';

import '../../models/category_model.dart';

class CategoryItem extends StatelessWidget {
  final int index;
  final bool isSelected;
  final VoidCallback onTap;
  const CategoryItem({
    super.key,
    required this.index,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 18),
      child: InkWell(
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
              color: isSelected
                  ? Theme.of(context).colorScheme.onPrimary
                  : Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  categories[index].imgPath,
                  height: 62.5,
                  width: 62.5,
                ),
                const SizedBox(height: 8),
                Text(
                  categories[index].categoryTitle,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : null,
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
