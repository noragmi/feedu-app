import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ScannerSuccessWidget extends StatelessWidget {
  const ScannerSuccessWidget({super.key, required this.text, this.onPressed});
  final String text;
   final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return  Container(
                  width: double.infinity,
                  padding:  EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Column(
                    children: [
                    Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 42,
                      ),
                       Gap(8),
                      Text(
                       text,
                        textAlign: TextAlign.center,
                        style:  TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                       Gap(12),
                      ElevatedButton(
                        onPressed: onPressed,
                        child:  Text('Scan Again'),
                      ),
                    ],
                  ),
                );
  }
}