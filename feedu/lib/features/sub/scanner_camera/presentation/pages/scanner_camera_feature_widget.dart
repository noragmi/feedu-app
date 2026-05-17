import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/cubit/scanner_camera_state.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/pages/dialog_join_scanning_widget.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/pages/scanner_custom_widget.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/pages/scanner_success_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/cubit/scanner_camera_cubit.dart';
import 'package:mobile_scanner/mobile_scanner.dart';


class ScannerCameraFeatureWidget extends StatelessWidget {
  const ScannerCameraFeatureWidget({super.key});
 @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ScannerCameraCubit(GetIt.I.get()),
      child: BlocConsumer<ScannerCameraCubit, ScannerCameraState>(
        listener: (context, state) {
          final cubit = context.read<ScannerCameraCubit>();

          if (state is ScannerCameraConfirmState) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) {
                return DialogJoinScanningWidget(title: 'Join Bootcamp', content: 'Do you want to send a request to join this bootcamp?',onPressedCancel: ()=> cubit.resetScanner() ,onPressedJoin:()async{  await cubit.joinBootcamp(
                          qrCodeValue: state.value,
                        );} ,);
                
              },
            );
          }

          if (state is ScannerCameraSuccessState) {
            context.showSnackBar(state.value);
          }

          
        },
        builder: (context, state) {
          final cubit = context.read<ScannerCameraCubit>();

          return Column(
            children: [
              if (state is ScannerCameraInitialState)
               Center(child: ScannerCustomWidget ( onTap:cubit.startScanner,text: ' scan QR code', icon :Icons.qr_code_scanner)),
           
             

              if (state is ScannerCameraScanningState)
                Column(
                  children: [
                   SizedBox(
                        height: 270,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: MobileScanner(
                            controller: cubit.controller,
                            onDetect: cubit.onDetect,
                          ),
                        ),
                      ),
                    Gap(12),
                    TextButton.icon(
                      onPressed: cubit.stopScanner,
                      icon:  Icon(Icons.close),
                      label: Text('Cancel Scan'),
                    ),
                  ],
                ),

              if (state is ScannerCameraSuccessState)
              ScannerSuccessWidget(text: state.value,onPressed: cubit.resetScanner,),
             

              if (state is ScannerCameraErrorState)
              ScannerCustomWidget ( onTap:cubit.startScanner,text: 'Try scan again', icon :Icons.error_outline,color: Colors.red,)
            
            ],
          );
        },
      ),
    );
  }
}
 