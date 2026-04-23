import 'package:flutter/material.dart';

import 'item_property.dart';

class PropertiesSection extends StatelessWidget {
  const PropertiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ItemProperty(propertyName: 'Size', propertyValue: 'Medium'),
          VerticalDivider(
              indent: 0, endIndent: 0, thickness: 1, color: Colors.grey),
          ItemProperty(propertyName: 'Calories', propertyValue: '150 Kcal'),
          VerticalDivider(
              indent: 0, endIndent: 0, thickness: 1, color: Colors.grey),
          ItemProperty(propertyName: 'Cooking', propertyValue: '15-20 Min'),
        ],
      ),
    );
  }
}
