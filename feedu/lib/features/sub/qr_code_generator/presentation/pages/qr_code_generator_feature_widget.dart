import 'package:feedu/features/sub/qr_code_generator/presentation/cubit/qr_code_generator_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/cubit/qr_code_generator_cubit.dart';
import 'package:qr_flutter/qr_flutter.dart';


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
