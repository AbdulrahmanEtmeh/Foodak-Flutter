import 'package:flutter/material.dart';
import 'package:food_delivery/widgets/icon_container.dart';

class CustomBackButton extends StatelessWidget {
  final double size;
  const CustomBackButton({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return IconContainer(
        size: size,
        icon: const Icon(Icons.arrow_back),
        onIconPressed: () {
          Navigator.pop(context);
        });
  }
}
