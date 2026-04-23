import 'package:flutter/material.dart';

class ProfileListTile extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String? subtitle;
  const ProfileListTile(
      {super.key, required this.iconData, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return ListTile(
      leading: Icon(
        iconData,
        color: Theme.of(context).colorScheme.onPrimary,
        size: isLandscape ? size.height * 0.085 : size.height * 0.035,
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: Theme.of(context).colorScheme.onPrimary,
        size: size.height * 0.035,
      ),
      subtitle: subtitle != null ? Text(subtitle!) : null,
    );
  }
}
