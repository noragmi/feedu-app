import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/sub/cardinfodashboard/data/models/cardinfodashboard_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseCardinfodashboardRemoteDataSource {
  Future<CardinfodashboardModel> getCardinfodashboard();
}


@LazySingleton(as: BaseCardinfodashboardRemoteDataSource)
class CardinfodashboardRemoteDataSource implements BaseCardinfodashboardRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   CardinfodashboardRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<CardinfodashboardModel> getCardinfodashboard() async {
    try {
      return CardinfodashboardModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
