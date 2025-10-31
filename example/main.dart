import 'package:flutter/material.dart';
import 'package:giff_dialog/giff_dialog.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Giffy Dialog Example')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => GiffyDialog(
                  image: Image.asset('assets/success.gif'),
                  title: 'Success!',
                  description: 'Operation completed successfully.',
                  onOkButtonPressed: () => Navigator.of(context).pop(),
                ),
              );
            },
            child: const Text('Show Dialog'),
          ),
        ),
      ),
    );
  }
}
