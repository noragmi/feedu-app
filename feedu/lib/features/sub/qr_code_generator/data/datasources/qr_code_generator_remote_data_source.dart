import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/sub/qr_code_generator/data/models/qr_code_generator_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseQrCodeGeneratorRemoteDataSource {
  Future<QrCodeGeneratorModel> getQrCodeGenerator();
}


@LazySingleton(as: BaseQrCodeGeneratorRemoteDataSource)
class QrCodeGeneratorRemoteDataSource implements BaseQrCodeGeneratorRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   QrCodeGeneratorRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<QrCodeGeneratorModel> getQrCodeGenerator() async {
    try {
      // here come from the supabase to get the id of the botcamp room 

      return QrCodeGeneratorModel(idClassRoom: 1);
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
