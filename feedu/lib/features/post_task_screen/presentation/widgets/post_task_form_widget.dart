import 'package:flutter/material.dart';

class PostTaskFormWidget extends StatelessWidget {
  const PostTaskFormWidget({super.key, required this.formKey});
  final GlobalKey<FormState> formKey;
  @override
  Widget build(BuildContext context) {
    return Form(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              Placeholder(fallbackHeight: 44, fallbackWidth: 318),//Here replace with regular text field widget
              Placeholder(fallbackHeight: 44, fallbackWidth: 320),//Here replace with category dropdown menu widget
              Placeholder(fallbackHeight: 44, fallbackWidth: 320),//Here replace with regular text field widget
              Placeholder(fallbackHeight: 44, fallbackWidth: 320),//Here replace with date selector widget
              Placeholder(fallbackHeight: 140, fallbackWidth: 320),//Here replace with large text field widget
            ],
          ),
        ),
      ),
    );
  }
}
