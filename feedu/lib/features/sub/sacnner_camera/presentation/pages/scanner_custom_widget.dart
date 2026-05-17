import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ScannerCustomWidget extends StatelessWidget {
  const ScannerCustomWidget({super.key, this.onTap, this.icon, required this.text, this.color});
   final void Function()? onTap;
   final  IconData? icon;
   final String text;
final Color? color;
  @override
  Widget build(BuildContext context) {
    return     InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(icon, size: 28,color: color,),
                        Gap(12),
                        Text(
                          text,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
  }
}
/*   InkWell(
                  onTap: cubit.startScanner,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.qr_code_scanner, size: 28),
                        Gap(12),
                        Text(
                          'Press to scan QR code',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ), */