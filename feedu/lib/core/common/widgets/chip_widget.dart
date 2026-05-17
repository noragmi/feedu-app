import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:flutter/widgets.dart';
import 'package:sizer/sizer.dart';

class ChipWidget extends StatelessWidget {
  const ChipWidget({super.key, required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 2.sizeSH(),
        vertical: 0.5.sizeSH(),
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
