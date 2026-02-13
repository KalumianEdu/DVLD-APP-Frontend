import 'package:flutter/material.dart';

class CustomElevatedButton extends StatefulWidget {
  VoidCallback customOnPressed;
  String nameofButton;
  CustomElevatedButton({
    super.key,
    required this.customOnPressed,
    required this.nameofButton,
  });

  @override
  State<CustomElevatedButton> createState() => _CustomElevatedButton();
}

class _CustomElevatedButton extends State<CustomElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(500, 45),
        shadowColor: Theme.of(context).colorScheme.surface,

        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: Theme.of(context).colorScheme.surface,
            width: 1.5,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
      onPressed: widget.customOnPressed,
      child: Text(
        widget.nameofButton,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
