import 'package:flutter/material.dart';

class GiffyDialog extends StatelessWidget {
  final Image image;
  final String title;
  final String description;
  final VoidCallback onOkButtonPressed;
  final String buttonOkText;

  const GiffyDialog({
    Key? key,
    required this.image,
    required this.title,
    required this.description,
    required this.onOkButtonPressed,
    this.buttonOkText = 'OK',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: image,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(description, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: onOkButtonPressed,
                  child: Text(buttonOkText),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
