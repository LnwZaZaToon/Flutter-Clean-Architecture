

import 'package:flutter_project/core/error/failures.dart';
import 'package:flutter_project/core/usecase/usecase.dart';
import 'package:flutter_project/feature/auth/domain/entities/user.dart';
import 'package:flutter_project/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class UserSignUp implements UseCase<User , UserSignUpParams> {
  final AuthRepository authRepository;
  const UserSignUp(this.authRepository);
  @override
  Future<Either<Failures, User>> call(UserSignUpParams params) async {
    return await authRepository.signUpWithEmailPassword(name: params.name, email: params.email, password: params.password) ;
  }

}

class UserSignUpParams {
  final String email;
  final String password;
  final String name;

  UserSignUpParams({required this.email, required this.password, required this.name});
  
}
