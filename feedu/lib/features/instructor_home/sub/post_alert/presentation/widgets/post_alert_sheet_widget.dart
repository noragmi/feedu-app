import 'package:feedu/core/common/widgets/cancel_button_widget.dart';
import 'package:feedu/core/common/widgets/confirmation_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class PostAlertSheetWidget extends HookWidget {
  const PostAlertSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        Text(
          "Post Alert",
          textAlign: .start,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Placeholder(
          fallbackHeight: 44,
          fallbackWidth: 218,
        ), //Here replace with drop down menu widget
        Placeholder(fallbackHeight: 44, fallbackWidth: 218),
        Placeholder(
          fallbackHeight: 150,
          fallbackWidth: 218,
        ), //Here replace with drop down menu widget
        Row(
          mainAxisAlignment: .center,
          spacing: 16,
          children: [
            CancelButtonWidget(
              buttonLabel: "Cancel",
              isStudent: false,
              onPressed: () => context.pop(), //implement the logic for cancel
            ),
            ConfirmationButtonWidget(
              buttonLabel: "Post Alert",
              isStudent: false,
              onPressed: () =>
                  context.pop(), //implement the logic for post alert
            ),
          ],
        ),
      ],
    );
  }
}
