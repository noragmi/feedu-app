import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/cubit/sacnner_camera_state.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/pages/dialog_join_scanning_widget.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/pages/scanner_custom_widget.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/pages/scanner_success_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/cubit/sacnner_camera_cubit.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
// SHOW dialog to check if he want to join if yes show succuss if no nothing happen or may say try gain 


class SacnnerCameraFeatureWidget extends StatelessWidget {
  const SacnnerCameraFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SacnnerCameraCubit(GetIt.I.get()),
      child: BlocConsumer<SacnnerCameraCubit, SacnnerCameraState>(
        listener: (context, state) {
          final cubit = context.read<SacnnerCameraCubit>();

          if (state is SacnnerCameraConfirmState) {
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

          if (state is SacnnerCameraSuccessState) {
            context.showSnackBar(state.value);
          }

          if (state is SacnnerCameraErrorState) {
            context.showSnackBar(state.message);
            cubit.resetScanner();
          }
        },
        builder: (context, state) {
          final cubit = context.read<SacnnerCameraCubit>();

          return Column(
            children: [
              if (state is SacnnerCameraInitialState)
               ScannerCustomWidget ( onTap:cubit.startScanner,text: 'Press to scan QR code', icon :Icons.qr_code_scanner),
           
             

              if (state is SacnnerCameraScanningState)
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

              if (state is SacnnerCameraSuccessState)
              ScannerSuccessWidget(text: state.value,onPressed: cubit.resetScanner,),
             

              if (state is SacnnerCameraErrorState)
              ScannerCustomWidget ( onTap:cubit.startScanner,text: 'Try scan again', icon :Icons.error_outline,color: Colors.red,)
            
            ],
          );
        },
      ),
    );
  }
}
   