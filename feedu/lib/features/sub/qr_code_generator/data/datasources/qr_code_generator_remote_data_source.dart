import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/features/sub/qr_code_generator/data/models/qr_code_generator_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseQrCodeGeneratorRemoteDataSource {
  Future<QrCodeGeneratorModel> getQrCodeGenerator();
}

@LazySingleton(as: BaseQrCodeGeneratorRemoteDataSource)
class QrCodeGeneratorRemoteDataSource
    implements BaseQrCodeGeneratorRemoteDataSource {
  final SupabaseClient _supabase;


  QrCodeGeneratorRemoteDataSource( this._supabase);



/*get qr code 
  here come from the supabase to get the id of the boot-camp room 
  the supabase i need to create the table and try the insert and  select the id from the  boot-camp
 */

  @override
  Future<QrCodeGeneratorModel> getQrCodeGenerator() async {
    try {
   
  /*  
  // here just for test
    final responseForAdding= await _supabase.from('bootcamps').insert({  'start_date': DateTime.now().toIso8601String(),
          'end_date': DateTime.now()
              .add(const Duration(days: 30))
              .toIso8601String(),'name':'flutter333333','description':'first bootcamb in flutter '}).select();
      
*/
  



      final respone = await _supabase
          .from('bootcamps')
          .select('id')
          .limit(1)
          .single();

      return QrCodeGeneratorModel(idClassRoom: respone['id'].toString());
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
