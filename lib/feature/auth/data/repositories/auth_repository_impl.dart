


import 'package:flutter_project/core/error/exceptions.dart';
import 'package:flutter_project/core/error/failures.dart';
import 'package:flutter_project/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_project/core/common/entities/user.dart';
import 'package:flutter_project/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb; 

class AuthRepositoryImpl implements AuthRepository{
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoryImpl(this.remoteDataSource);
  // @override
  // Future<Either<Failures, User>> loginWithEmailPassword({required String email, required String password}) async {
  //   try {
  //     final userId  = await remoteDataSource.loginWithEmailPassword(email: email, password: password);
  //     return right(userId);
      
  //   } on ServerException catch  (e) {
  //     return left(Failures(e.message));
  //   }
  // }
  // @override
  // Future<Either<Failures, User>> signUpWithEmailPassword({required String name, required String email, required String password}) async {
  //   try{
  //     final user = await remoteDataSource.signUpWithEmailPassword(name: name, email: email, password: password);
  //     return right(user);
  //   }
  //   on ServerException catch (e){
  //     return left(Failures(e.message));
  //   }
  // }
  @override
  Future<Either<Failures, User>> currentUser() async {
      try{
        final user = await remoteDataSource.getCurrentUserData();
        if(user == null) {
          return left(Failures('User not logged in '));
        }
        return right(user);
      }
      on ServerException catch (e){
        return left(Failures(e.message));
        
      }
    // TODO: implement currentUser  
    
  }
    @override
  Future<Either<Failures, User>> loginWithEmailPassword({required String email, required String password}) async {
     return _getUser(() async =>await remoteDataSource.loginWithEmailPassword(email: email, password: password));
  }
    @override
  Future<Either<Failures, User>> signUpWithEmailPassword({required String name, required String email, required String password}) async {

      return _getUser(() async =>await remoteDataSource.signUpWithEmailPassword(name: name, email: email, password: password));
  }

  Future<Either<Failures, User>> _getUser(Future<User> Function() fn) async {
    try{
      final user = await fn();
      return right(user);
    }
    on sb.AuthException catch (e ){
      return left(Failures(e.message));
    }
    on ServerException catch (e){
      return left(Failures(e.message));
    }
  }


}