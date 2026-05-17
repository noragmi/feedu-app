import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/features/sub/request_message/data/models/request_message_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseRequestMessageRemoteDataSource {
  Future<List<RequestMessageModel>> getRequestMessages();

  Future<void> addRequestMessage({
    required String studentId,
    required String bootcampId,
    required String bootcampName,
  });

  Future<void> deleteRequestMessage({
      required String studentId, required String bootcampId
  });
}

@LazySingleton(as: BaseRequestMessageRemoteDataSource)
class RequestMessageRemoteDataSource
    implements BaseRequestMessageRemoteDataSource {
  final SupabaseClient _supabase;

  RequestMessageRemoteDataSource(this._supabase);


// this method to get all the Request Messages  fro supabase that the student 
  @override
  Future<List<RequestMessageModel>> getRequestMessages() async {
    try {

      final response = await _supabase
        .from('request_messages')
        .select('''
          student_id,
          bootcamp_id,
          students (
            id,
            first_name,
            last_name,
            national_id

          ),
          bootcamps (
            id,
            name
          )
        ''');
debugPrint("********************************************${response}");
    return (response as List)
        .map((json) => RequestMessageModel.fromJson(json))
        .toList();
/*
      final response = await _supabase
          .from('request_messages')
          .select();

    // only need the name and the id to show 

  //here to make sure  list of model to return the method 
      return (response as List)
          .map((json) => RequestMessageModel.fromJson(json))
          .toList();*/
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }



  @override
  Future<void> addRequestMessage({
    required String studentId,
    required String bootcampId,
    required String bootcampName,
  }) async {
    try {


      // ifound the error it is 
      // the problem here not insert into the bootcamp mermber 
    await _supabase.from('bootcamp_members').insert({
        'user_id': studentId,
        'bootcamp_id': bootcampId.toString(),
        'status': 'active',
      }).select();


// delete the student from the table after insert no need to be there 
    await _supabase
        .from('request_messages')
        .delete()
        .eq('bootcamp_id', bootcampId)
        .eq('student_id', studentId);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }



// remove the student not in camp 

  @override
  Future<void> deleteRequestMessage({
    required String studentId, required String bootcampId
  }) async {
    try {
      await _supabase.from('request_messages').delete().eq('bootcamp_id', bootcampId ).eq('student_id', studentId );
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
