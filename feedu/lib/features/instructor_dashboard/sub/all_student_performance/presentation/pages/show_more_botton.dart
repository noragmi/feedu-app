import 'package:flutter/material.dart';

class ShowMoreBotton extends StatelessWidget {
  const ShowMoreBotton({super.key, required this.isExpanded, required this.moreCount, required this.onTap});

  
  final bool isExpanded;
  final int moreCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // هنا يعرض طلاب زيادة
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Center(
          child: Text(
            isExpanded
                ? 'Show Less'
                : 'Show All Students ($moreCount more)',
            style: const TextStyle(
              color: Color(0xff1565C0),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}