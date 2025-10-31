# Giffy Dialog Legacy

A lightweight Flutter package providing animated image dialogs.
This version (0.1.3) is compatible with Flutter 2.0.6 / Dart 2.12.

## Usage Example

```dart
showDialog(
  context: context,
  builder: (_) => GiffyDialog(
    image: Image.asset('assets/success.gif'),
    title: 'Success!',
    description: 'Operation completed successfully.',
    onOkButtonPressed: () => Navigator.of(context).pop(),
  ),
);
```
