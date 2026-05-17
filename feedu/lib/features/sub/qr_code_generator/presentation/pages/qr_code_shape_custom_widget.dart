import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeShapeCustomWidget extends StatelessWidget {
  const QrCodeShapeCustomWidget({super.key, required this.text, required this.message, required this.qrCodeDefault});
  final String text ;
  final String message ;
  final String qrCodeDefault;

  @override
  Widget build(BuildContext context) {
    return Center( child: SingleChildScrollView(
                          child: Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                       Icon(
                                        Icons.qr_code_scanner_rounded,
                                        color: Colors.deepPurple,
                                      ),
                                      Gap(8),
                                     
                                       Text(
                                        'Class QR Code',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Gap(8),
                                      IconButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        icon: const Icon(Icons.close_rounded),
                                      ),
                                    ],
                                  ),
                                  Gap(16),
                          
                                  QrImageView(
                                    data: qrCodeDefault ,
                                    version: QrVersions.auto,
                                    size: 220,
                                  ),
                                  Gap(12),
                          
                                  Text(
                                    message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
  }
}