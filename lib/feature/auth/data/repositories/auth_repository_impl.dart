


import 'package:flutter_project/core/error/exceptions.dart';
import 'package:flutter_project/core/error/failures.dart';
import 'package:flutter_project/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_project/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepositoryImpl implements AuthRepository{
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoryImpl(this.remoteDataSource);
  @override
  Future<Either<Failures, String>> loginWithEmailPassword({required String email, required String password}) async {
    try {
      final userId  = await remoteDataSource.loginWithEmailPassword(email: email, password: password);
      return right(userId);
      
    } on ServerException catch  (e) {
      return left(Failures(e.message));
    }
  }
  @override
  Future<Either<Failures, String>> signUpWithEmailPassword({required String name, required String email, required String password}) async {
    try{
      final userId = await remoteDataSource.signUpWithEmailPassword(name: name, email: email, password: password);
      return right(userId);
    }
    on ServerException catch (e){
      return left(Failures(e.message));
    }
  }

}