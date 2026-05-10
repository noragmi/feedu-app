import 'package:feedu/core/navigation/routers.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TextChangable extends StatelessWidget {
  const TextChangable({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign:TextAlign.start,
      text: TextSpan(
        style:TextStyle(fontSize:10,color: Color.fromARGB(255, 2, 2, 38)),
        text:
            ''' By signing up, I confirm that I have read and agree to the ''',
        children: [ 
          TextSpan(text: "Terms of Use",recognizer:TapGestureRecognizer()
                ..onTap = () { context.go(Routes.signIn);}),
          TextSpan(text: 'and'),
          TextSpan(text: 'Privacy Policy ',style:TextStyle(color: Color.fromARGB( 255, 159, 159, 255)))
        ],
      ),
      selectionRegistrar: SelectionContainer.maybeOf(context),
      selectionColor: Color(0xAF6694e8),
    );
  }
}
