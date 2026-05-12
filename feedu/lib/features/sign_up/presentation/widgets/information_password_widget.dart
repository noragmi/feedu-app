import 'package:flutter/material.dart';
import 'package:info_popup/info_popup.dart';

class InformationPasswordWidget extends StatelessWidget {
  const InformationPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InfoPopupWidget(
      contentMaxWidth: 220,

      contentTitle: '''
the password have to:
• At least 8 characters
• At least one uppercase letter
• At least one number
''',

      dismissTriggerBehavior:
          PopupDismissTriggerBehavior.anyWhere,

      areaBackgroundColor: Colors.transparent,

      arrowTheme:  InfoPopupArrowTheme(
        color: Color(0xFF6C63FF),
        arrowDirection: ArrowDirection.up,
      ),

      contentTheme: InfoPopupContentTheme(
        infoContainerBackgroundColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),

        contentBorderRadius: BorderRadius.all(
          Radius.circular(14),
        ),

        infoTextStyle: TextStyle(
          fontSize: 13,
          height: 1.5,
          color: Color(0xFF2D2D2D),
          fontWeight: FontWeight.w500,
        ),

        infoTextAlign: TextAlign.start,
      ),

      child: Icon(
        Icons.info_outline_rounded,
        size: 19,
        color: Colors.deepPurple.withValues(alpha: 0.7),
      ),
    );
  }
}