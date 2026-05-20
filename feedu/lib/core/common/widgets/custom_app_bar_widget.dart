import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppBarWidget({
    super.key,
    required this.isStudent,
    this.content,
    required this.canNavigateBack, this.bottom, this.toolbarHeight,
    this.centerTitle, this.leading,
 
  });
  final bool isStudent;
  final Widget? content;
  final bool canNavigateBack;
    final PreferredSizeWidget? bottom;
    final double? toolbarHeight;
  final bool? centerTitle;
  final Widget? leading;
  @override
  Size get preferredSize => Size.fromHeight(100);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight:  toolbarHeight ?? 100,
      elevation: 0,
      primary: true,
      automaticallyImplyLeading: false,
      leading: canNavigateBack
          ? IconButton(
              onPressed: () => context.pop(),
              iconSize: 32,
              icon: Icon(Icons.arrow_back_rounded, color: Colors.white),
            )
          : leading,
      backgroundColor: isStudent ? Color(0xFF5C3DBB) : Color(0xFF0065D0),
      shape: RoundedRectangleBorder(
        borderRadius: .vertical(bottom: Radius.circular(32)),
      ),
      title: Padding(padding: .only(top: 10, right: 16), child: content),
  
      bottom:bottom,
      centerTitle: centerTitle ?? true,
    );
  }
}
