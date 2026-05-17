import 'package:flutter/material.dart';

class DialogJoinScanningWidget extends StatelessWidget {
  const DialogJoinScanningWidget({
    super.key,
    this.onPressedJoin,
    this.onPressedCancel,
    required this.title,
    required this.content,
  });

  final void Function()? onPressedJoin;
  final void Function()? onPressedCancel;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: Text(title),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);

            onPressedCancel?.call();
          },
          child:  Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            Navigator.pop(context);

            onPressedJoin?.call();
          },
          child:  Text('Join'),
        ),
      ],
    );
  }
}