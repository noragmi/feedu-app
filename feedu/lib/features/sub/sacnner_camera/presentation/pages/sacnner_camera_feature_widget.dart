import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/cubit/sacnner_camera_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/cubit/sacnner_camera_cubit.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
// SHOW dialog to check if he want to join if yes show secsuss if no nothing hapend or may say try gain 





class SacnnerCameraFeatureWidget extends StatelessWidget {
  const SacnnerCameraFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SacnnerCameraCubit(GetIt.I.get()),
      child: BlocConsumer<SacnnerCameraCubit, SacnnerCameraState>(
        listener: (context, state) {
          if (state is SacnnerCameraSuccessState) {
            context.showSnackBar(state.value);
          }
          if (state is SacnnerCameraErrorState) {
            context.showSnackBar(state.message);
          }
        },
        builder: (context, state) {
          return Builder(
            builder: (context) {
              final cubit = context.read<SacnnerCameraCubit>();
              return Column(
                children: [
                  if (state is SacnnerCameraInitialState)
                    InkWell(
                      onTap: cubit.startScanner,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.qr_code_scanner),
                            SizedBox(width: 12),
                            Text('Press to scan QR code'),
                          ],
                        ),
                      ),
                    ),

                  if (state is SacnnerCameraScanningState)
                    Column(
                      children: [
                        SizedBox(
                          height: 260,
                          width: double.infinity,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: MobileScanner(
                              controller: cubit.controller, //MobileScannerController? controller
                              onDetect: cubit.onDetect,
                            ),
                          ),
                        ),

                        const Gap(8),

                        TextButton(
                          onPressed: cubit.stopScanner,
                          child: const Text('Cancel'),
                        ),
                      ],
                    ),

                /*  if (state is SacnnerCameraSuccessState)
                    InkWell(
                      onTap: cubit.resetScanner,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.green.shade200),
                        ),
                        child: Text(
                              'Press to scan again',
                              style: TextStyle(fontSize: 12),
                            
                          
                        ),
                      ),
                    ),*/
                ],

                /*
                if (state is SacnnerCameraInitialState)
  SizedBox(
    height: 260,
    width: double.infinity,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: MobileScanner(
        controller: cubit.controller,
        onDetect: cubit.onDetect,
      ),
    ),
  ),

if (state is SacnnerCameraSuccessState)
  Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      children: [
        const Text(
          'Scanned Result',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        const Gap(8),

        Text(
          state.value,
          textAlign: TextAlign.center,
        ),

        const Gap(12),

        ElevatedButton(
          onPressed: cubit.resetScanner,
          child: const Text('Scan Again'),
        ),
          const Gap(12),
      ],
    ),
  ),
               
Gap(12)
              

              ,  if (state is SacnnerCameraSuccessState)
                  Text(
                    state.value,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

               Gap(5),

                ElevatedButton(
                  onPressed: cubit.resetScanner,
                  child: const Text('Scan Again'),
                ),
              ],
            ),
          )*/
              );
            },
          );
        },
      ),
    );
  }
}
