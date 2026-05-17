import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/cubit/scanner_camera_cubit.dart';


class ScannerCameraFeatureWidget extends StatelessWidget {
  const ScannerCameraFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ScannerCameraCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<ScannerCameraCubit>();
          return Column(children: [
              
              ],
            );
        },
      ),
    );
  }
}
