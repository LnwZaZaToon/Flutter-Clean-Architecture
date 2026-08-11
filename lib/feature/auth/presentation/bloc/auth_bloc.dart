import 'package:bloc/bloc.dart';
import 'package:flutter_project/feature/auth/domain/entities/user.dart';
import 'package:flutter_project/feature/auth/domain/usecases/user_sign_up.dart';
import 'package:meta/meta.dart';


part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  AuthBloc({required UserSignUp userSignUp}) : _userSignUp = userSignUp, super(AuthInitial()) {
    on<AuthSignup>((event, emit) async {
      emit(AuthLoading());
      final res = await _userSignUp(UserSignUpParams(email: event.email, password: event.password, name: event.name));
      res.fold((failure)=> emit(AuthFailure(failure.message)) ,
       (user)=>emit(AuthSuccess(user)));
    });
  }
}
