import 'package:flutter/material.dart';

class IconContainer extends StatelessWidget {
  final Widget icon;
  final VoidCallback onIconPressed;
  final double size;
  const IconContainer({
    super.key,
    required this.size,
    required this.icon,
    required this.onIconPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          shape: BoxShape.circle,
        ),
        child: Align(
          alignment: Alignment.center,
          child: IconButton(
            icon: icon,
            color: Colors.red,
            iconSize: size,
            onPressed: onIconPressed,
          ),
        ),
      ),
    );
  }
}
