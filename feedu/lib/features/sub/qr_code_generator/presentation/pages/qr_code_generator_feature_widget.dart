import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/cubit/qr_code_generator_state.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/pages/qr_code_shape_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/cubit/qr_code_generator_cubit.dart';

class QrCodeGeneratorFeatureWidget extends StatelessWidget {
  const QrCodeGeneratorFeatureWidget({super.key, required this.classRoomId});
  final String classRoomId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QrCodeGeneratorCubit(
        GetIt.I.get(),
      )..getQrCodeGeneratorMethod(), // we did this cause  only  one method we have
      child: BlocBuilder<QrCodeGeneratorCubit, QrCodeGeneratorState>(
        builder: (context, state) {
          String qrCodeDefault = 'go back to the instructor ';
          String message = 'add successfully';

          if (state is QrCodeGeneratorLoadingState) {
            // state loading
            return Center(child: LoadingWidget());
          }

          if (state is QrCodeGeneratorErrorState) {
            // qrCode Default
            qrCodeDefault;
            message = 'Something go wrong';

            // error state  if there is no internet if there is no data to show
          }

          if (state is QrCodeGeneratorSuccessState) {
            qrCodeDefault = state.qrValue.isNotEmpty == true
                ? state.qrValue
                : qrCodeDefault;

            message = 'Scan this QR code to join the classroom';
          }

          return Center(
            child: IconButton(
              iconSize: 55,
              color: Colors.deepPurple,
              icon: const Icon(Icons.qr_code_2_rounded),
              onPressed: () {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (dialogContext) {
                    return QrCodeShapeCustomWidget(
                      message: message,
                      qrCodeDefault: qrCodeDefault,
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
