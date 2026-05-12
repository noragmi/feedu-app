import 'package:flutter/material.dart';

class BackGroundCard extends StatelessWidget {
  const BackGroundCard({
    super.key,
    required this.children,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.maxWidth,
  });

  final List<Widget> children;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: width,
        height: height,
        // it should be flexible
        constraints: BoxConstraints(maxWidth: maxWidth ?? 500),
        margin: margin ?? EdgeInsets.symmetric(horizontal: 26),
        padding: padding ?? EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              spreadRadius: 2,
              offset: Offset(0, 8),
            ),
          ],
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: children,
        ),
      ),
    );
  }
}
