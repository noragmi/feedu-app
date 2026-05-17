import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/cubit/qr_code_generator_state.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/pages/qr_code_shape_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/cubit/qr_code_generator_cubit.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeGeneratorFeatureWidget extends StatelessWidget {
  const QrCodeGeneratorFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QrCodeGeneratorCubit(
        GetIt.I.get(),
      )..getQrCodeGeneratorMethod(), // we did this cause  only  one method we have
      child: BlocBuilder<QrCodeGeneratorCubit, QrCodeGeneratorState>(
        builder: (context, state) {
          String qrCodeDefault='go back to the instructor ';
           String message = '';

          if (state is QrCodeGeneratorLoadingState) {
            // state loading
            return Center(child: LoadingWidget());
          }

          if (state is QrCodeGeneratorErrorState) {// qrCode Default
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



            
            //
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
                      return  QrCodeShapeCustomWidget (text: '', message:message, qrCodeDefault: qrCodeDefault,);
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

/*class QrCodeGeneratorFeatureWidget extends StatelessWidget {
  const QrCodeGeneratorFeatureWidget({super.key});

  static const String defaultQrValue = 'DEFAULT_CLASS_QR';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QrCodeGeneratorCubit(GetIt.I.get())
        ..getQrCodeGeneratorMethod(),
      child: BlocBuilder<QrCodeGeneratorCubit, QrCodeGeneratorState>(
        builder: (context, state) {
          String qrValue = defaultQrValue;
          String message = 'Default QR Code';

          if (state is QrCodeGeneratorLoadingState) {
            return const Center(child: LoadingWidget());
          }

          if (state is QrCodeGeneratorSuccessState) {
            qrValue = state.qrValue?.isNotEmpty == true
                ? state.qrValue!
                : defaultQrValue;

            message = 'Scan this QR code to join the classroom';
          }

          if (state is QrCodeGeneratorErrorState) {
            qrValue = defaultQrValue;
            message = 'Offline Mode - Using default QR Code';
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
                    return Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.qr_code_scanner_rounded,
                                  color: Colors.deepPurple,
                                ),
                                const Gap(8),
                                const Expanded(
                                  child: Text(
                                    'Class QR Code',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                  },
                                  icon: const Icon(Icons.close_rounded),
                                ),
                              ],
                            ),

                            const Gap(16),

                            QrImageView(
                              data: qrValue,
                              version: QrVersions.auto,
                              size: 220,
                            ),

                            const Gap(12),

                            Text(
                              message,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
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
} */


/*
class QrCodeGeneratorFeatureWidget extends StatelessWidget {
  const QrCodeGeneratorFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          QrCodeGeneratorCubit(GetIt.I.get())..getQrCodeGeneratorMethod(),// we did this cause  only  one method we have 
      child: BlocBuilder<QrCodeGeneratorCubit, QrCodeGeneratorState>(
        builder: (context, state) {
          if (state is QrCodeGeneratorLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is QrCodeGeneratorErrorState) {
            return _NiceMessageCard(
              icon: Icons.wifi_off_rounded,
              title: 'Connection Problem',
              message: _cleanErrorMessage(state.message),
            );
          }

          if (state is QrCodeGeneratorSuccessState) {
            final qrValue = state.qrValue.trim();

            if (qrValue.isEmpty) {
              return const _NiceMessageCard(
                icon: Icons.qr_code_2_rounded,
                title: 'No QR Code Found',
                message: 'There is no QR code available for this classroom yet.',
              );
            }

            return Center(
              child: IconButton(
                iconSize: 55,
                color: Colors.deepPurple,
                icon: const Icon(Icons.qr_code_2_rounded),
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (dialogContext) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.qr_code_scanner_rounded,
                                    color: Colors.deepPurple,
                                  ),
                                  const SizedBox(width: 8),
                                  const Expanded(
                                    child: Text(
                                      'Class QR Code',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                    },
                                    icon: const Icon(Icons.close_rounded),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              QrImageView(
                                data: qrValue ,
                                version: QrVersions.auto,
                                size: 220,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Scan this QR code to join the classroom',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

String _cleanErrorMessage(String error) {
  final lowerError = error.toLowerCase();

  if (lowerError.contains('socket') ||
      lowerError.contains('network') ||
      lowerError.contains('connection') ||
      lowerError.contains('internet')) {
    return 'Please check your internet connection and try again.';
  }

  if (lowerError.contains('not found') ||
      lowerError.contains('no rows') ||
      lowerError.contains('empty')) {
    return 'No QR code is available right now.';
  }

  return 'Something went wrong. Please try again later.';
}

class _NiceMessageCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const _NiceMessageCard({
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.deepPurple.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.deepPurple.withOpacity(0.2),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 48,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/
/*

class QrCodeGeneratorFeatureWidget extends StatelessWidget {
  const QrCodeGeneratorFeatureWidget({super.key});



  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QrCodeGeneratorCubit(GetIt.I.get()) ..getQrCodeGeneratorMethod(),
      child: BlocBuilder<QrCodeGeneratorCubit, QrCodeGeneratorState>(
        builder: (context, state) {


          if (state is QrCodeGeneratorLoadingState) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is QrCodeGeneratorErrorState) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state is QrCodeGeneratorSuccessState) {
            return Center(
              child: IconButton(
                iconSize: 55,
                color: Colors.deepPurple,
                icon: const Icon(Icons.qr_code_2_rounded),
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (dialogContext) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.qr_code_scanner_rounded,
                                    color: Colors.deepPurple,
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Class QR Code',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                Gap(3),
                                  IconButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                    },
                                    icon: const Icon(Icons.close_rounded),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 16),

                              QrImageView(
                                data: state.qrValue,
                                version: QrVersions.auto,
                                size: 220,
                              ),

                              const SizedBox(height: 12),

                              const Text(
                                'Scan this QR code to join the classroom',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}*//*
class QrCodeGeneratorFeatureWidget extends StatelessWidget {
  const QrCodeGeneratorFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
    create: (context) => QrCodeGeneratorCubit(GetIt.I.get())..getQrCodeGeneratorMethod(),
   
            // غيري الاسم حسب الميثود عندك
      child: BlocBuilder<QrCodeGeneratorCubit, QrCodeGeneratorState>(
        builder: (context, state) {
          if (state is QrCodeGeneratorLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is QrCodeGeneratorErrorState) {
            return Center(child: Text(state.message));
          }

          if (state is QrCodeGeneratorSuccessState) {
            return Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: true, // يقدر يقفله بالضغط برا
                    builder: (dialogContext) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        title: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.qr_code_2_rounded,
                                color: Colors.deepPurple,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text('QR Code'),
                          ],
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            QrImageView(
                              data: state.qrValue,
                              version: QrVersions.auto,
                              size: 220,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Scan this QR code',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton.icon(
                            onPressed: () {
                              Navigator.pop(dialogContext);
                            },
                            icon: const Icon(Icons.close_rounded),
                            label: const Text('Close'),
                          ),
                        ],
                      );
                    },
                  );
                },
                icon: const Icon(Icons.qr_code_scanner_rounded),
                label: const Text('Show QR Code'),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}*/
/*




class QrCodeGeneratorFeatureWidget extends StatelessWidget {
  const QrCodeGeneratorFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QrCodeGeneratorCubit(GetIt.I.get()),
      child: BlocBuilder<QrCodeGeneratorCubit, QrCodeGeneratorState>(
        builder: (context, state) { // here wee did the column so no need to add the return value inside the column 
               // final cubit = context.read<QrCodeGeneratorCubit>(); 
              
            if (state is QrCodeGeneratorLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is QrCodeGeneratorSuccessState) {
            return Center(
              child: QrImageView(
                data: state.qrValue,
                version: QrVersions.auto,
                size: 200,
              ),
            );
          }

          if (state is QrCodeGeneratorErrorState) {
            return Center(child: Text(state.message));
          }
              

          
          if (state is QrCodeGeneratorLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is QrCodeGeneratorSuccessState) {
            return Center(
              child: QrImageView(
                data: state.qrValue,
                version: QrVersions.auto,
                size: 200,
              ),
            );
          }

          if (state is QrCodeGeneratorErrorState) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();// here for the  builder 
        
    
    
  

          /*

                  if (state is QrCodeGeneratorErrorState) 
                   context.showSnackBar(state.message),
      

              if (state is QrCodeGeneratorInitialState  )
            SizedBox(height: 20,width: 20,child: Card(color:Colors.amber),),


              
              if(state is QrCodeGeneratorSuccessState)
                  QrImageView(
        data: '1234567890',
        version: QrVersions.auto,
        size: 200.0,
      ),


                  if (state is QrCodeGeneratortryState  )  
                  SizedBox(height: 20,width: 20,child: Card(color:Colors.black),),*/
                  
                    
                  
        
  }  ),
    );
  }
}
*/