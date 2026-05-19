import 'dart:convert';

import 'package:feedu/core/common/models/submission_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BasePostGradeSecondScreenRemoteDataSource {
  Future<List<SubmissionModel>> getSubmissionsForStudent({
    required String studentId,
  });
}

@LazySingleton(as: BasePostGradeSecondScreenRemoteDataSource)
class PostGradeSecondScreenRemoteDataSource
    implements BasePostGradeSecondScreenRemoteDataSource {
  final SupabaseClient _supabase;

  PostGradeSecondScreenRemoteDataSource(this._supabase);

  @override
  Future<List<SubmissionModel>> getSubmissionsForStudent({
    required String studentId,
  }) async {
    try {
      // 1) Call the our custom RPC that might return:
      //      - a List of rows (common), or a single Map (one row)
      //      - a JSON string (rare), or  null (no results).
      final response = await _supabase.rpc(
        'get_submissions_for_student',
        params: {'p_student_id': studentId},
      );
      if (response == null) return [];
      final List<dynamic> rows;
      //Normalize the RPC response since to safely handle the response
      switch (response.runtimeType.toString()) {
        case 'List<dynamic>':
        case 'List<Map<String, dynamic>>':
          rows = response as List<dynamic>;
          break;
        case 'Map<String, dynamic>':
        case '_InternalLinkedHashMap<String, dynamic>':
          rows = [response];
          break;
        // If the RPC returned a JSON string, decode it and then handle the decoded value
        case 'String':
          final decoded = jsonDecode(response as String);
          if (decoded is List) {
            rows = decoded;
          } else if (decoded is Map) {
            rows = [decoded];
          } else {
            rows = [];
          }
          break;
        // Default fallback
        default:
          if (response is List) {
            rows = response;
          } else if (response is Map) {
            rows = [response];
          } else if (response is Iterable) {
            rows = List<dynamic>.from(response);
          } else {
            rows = [];
          }
      }
      // 4) Convert each row into a SubmissionModel.
      //    We use map()) to transform rows and whereType() to drop any
      //    nulls or malformed entries so row won't break the whole response.
      final submissions = rows
          .map<SubmissionModel?>((row) {
            try {
              final Map<String, dynamic> mapRow;
              if (row is Map<String, dynamic>) {
                mapRow = row;
              } else if (row is Map) {
                mapRow = Map<String, dynamic>.from(row);
              } else if (row is String) {
                final decoded = jsonDecode(row);
                if (decoded is Map<String, dynamic>) {
                  mapRow = decoded;
                } else if (decoded is Map) {
                  mapRow = Map<String, dynamic>.from(decoded);
                } else {
                  return null;
                }
              } else {
                //skip any unsupported type
                return null;
              }
              return SubmissionModel.fromJson(mapRow);
            } catch (_) {
              return null;
            }
          }) // whereType filters out any nulls.
          .whereType<SubmissionModel>()
          .toList();
      return submissions;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
