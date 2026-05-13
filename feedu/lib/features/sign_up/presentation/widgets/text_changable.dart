import 'package:feedu/features/sign_up/presentation/widgets/show_dialog_prvicy.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TextChangable extends StatelessWidget {
  const TextChangable({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: 11,
            color: Color.fromARGB(255, 2, 2, 38),
            height: 1.5,
          ),

          children: [
            TextSpan(
              text:
                  'By signing up, I confirm that I have read and agree to the ',
            ),

            TextSpan(
              text: 'Terms of Use',
              style: TextStyle(
                color: Color.fromARGB(255, 159, 159, 255),
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return ShowDialogPrvicy(
                        title: 'Terms of Use',
                        description: '''
 terms...

• ----------------
• -------------
• -----------------
      ''',
                      );
                    },
                  );
                },
            ),

            TextSpan(text: ' and '),

            TextSpan(
              text: 'Privacy Policy',
              style: TextStyle(
                color: Color.fromARGB(255, 159, 159, 255),
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return ShowDialogPrvicy(
                        title: 'Terms of Use',
                        description: '''
 policy...

• ------------------
• -----------------
• ------------------
      ''',
                      );
                    },
                  );
                },
            ),
          ],
        ),
      ),
    );
  }
}
//dashboard instructor 