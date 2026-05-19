
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/top_less_student_entity.dart';

import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/data/datasources/top_less_student_remote_data_source.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/data/models/top_less_student_model.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/repositories/top_less_student_repository_domain.dart';

@LazySingleton(as: TopLessStudentRepositoryDomain)
class TopLessStudentRepositoryData implements TopLessStudentRepositoryDomain {
  final BaseTopLessStudentRemoteDataSource remoteDataSource;

  TopLessStudentRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<TopLessStudentEntity>, Failure>> getTopStudent({
    required String bootcampId,
  }) async {
    try {
      final response = await remoteDataSource.getTopStudent(
        bootcampId: bootcampId
      );

      return Success(response.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<List<TopLessStudentEntity>, Failure>> getLessStudent({
    required String bootcampId,
  }) async {
    try {
      final response = await remoteDataSource.getLessStudent(
        bootcampId: bootcampId,
      );

      return Success(response.map((e) => e.toEntity()).toList());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}

/*
@LazySingleton(as: TopLessStudentRepositoryDomain)
class TopLessStudentRepositoryData implements TopLessStudentRepositoryDomain{
  final BaseTopLessStudentRemoteDataSource remoteDataSource;


  TopLessStudentRepositoryData(this.remoteDataSource);

@override
  Future<Result<TopLessStudentEntity, Failure>> getTopLessStudent() async {
    try {
      final response = await remoteDataSource.getTopLessStudent();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
  
  @override
  Future<Result<List<TopLessStudentEntity>, Failure>> getLessStudent({required String bootcampId, required bool isTop}) {
      try {
      final response = await remoteDataSource.getTopLessStudent();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
  
  @override
  Future<Result<List<TopLessStudentEntity>, Failure>> getTopStudent({required String bootcampId, required bool isTop}) {
     try {
      final response = await remoteDataSource.getTopLessStudent();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}*/
