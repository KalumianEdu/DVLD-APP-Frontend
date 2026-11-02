import 'package:flutter/material.dart';

class CustomInkwellSnackbar extends StatelessWidget {
  final Widget widget;
  final String message;

  CustomInkwellSnackbar({required this.widget, required this.message});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      },
      child: widget,
    );
  }
}
