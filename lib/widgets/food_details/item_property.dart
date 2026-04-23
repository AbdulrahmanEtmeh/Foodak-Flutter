import 'package:flutter/material.dart';

class ItemProperty extends StatelessWidget {
  final String propertyName;
  final String propertyValue;
  const ItemProperty({
    super.key,
    required this.propertyName,
    required this.propertyValue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          propertyName,
          style: Theme.of(context)
              .textTheme
              .titleSmall!
              .copyWith(color: Colors.grey),
        ),
        Text(
          propertyValue,
          style: Theme.of(context)
              .textTheme
              .headlineSmall!
              .copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
