import 'package:flutter/material.dart';

class CustomListTileProfile extends StatelessWidget {
  String title;
  Icon choseIcon;
  String trailingText;

  CustomListTileProfile({
    super.key,
    required this.title,
    required this.choseIcon,
    required this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ListTile(
      leading: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSecondary,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: EdgeInsets.all(10),
        child: choseIcon,
      ),

      title: Text(title),
      trailing: Text(
        trailingText,
        style: TextStyle(),
        textAlign: TextAlign.start,
      ),
    );
  }
}
