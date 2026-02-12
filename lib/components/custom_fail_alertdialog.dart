import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class CustomFailAlertdialog extends StatelessWidget {
  final title;
  final content;

  const CustomFailAlertdialog({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(content, textAlign: TextAlign.center),
          Lottie.asset(
            "assets/lottie/BouncyFail.json",
            width: 100,
            height: 100,
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text("OK"),
        ),
      ],
    );
  }
}
