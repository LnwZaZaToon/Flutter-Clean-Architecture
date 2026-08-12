
import 'package:flutter_project/core/error/failures.dart';
import 'package:flutter_project/core/usecase/usecase.dart';
import 'package:flutter_project/core/common/entities/user.dart';
import 'package:flutter_project/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class CurrentUser implements UseCase<User,NoParams>{
  final AuthRepository authRepository;
  CurrentUser(this.authRepository);

  @override
  Future<Either<Failures, User>> call(NoParams params) async {
    return await authRepository.currentUser(); 
  }

}
