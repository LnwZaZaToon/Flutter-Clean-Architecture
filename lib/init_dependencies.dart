import 'package:flutter_project/core/secretes/app_secretes.dart';
import 'package:flutter_project/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_project/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_project/feature/auth/domain/repository/auth_repository.dart';
import 'package:flutter_project/feature/auth/domain/usecases/user_sign_up.dart';
import 'package:flutter_project/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final serviceLocator = GetIt.instance;

Future<void> init_dependencies() async {
  _initAuth();
  final superbase = await Supabase.initialize(url: AppSecretes.supabaseUrl, anonKey: AppSecretes.supabaseAnnonKey);
  serviceLocator.registerLazySingleton(() => superbase.client);
}


void _initAuth(){
 serviceLocator.registerFactory<AuthRemoteDataSource>(()=> AuthRemoteDataSourceImpl(serviceLocator()),);
 serviceLocator.registerFactory<AuthRepository>(()=> AuthRepositoryImpl(serviceLocator()),);
 serviceLocator.registerFactory(()=> UserSignUp(serviceLocator()),);

 serviceLocator.registerLazySingleton(()=> AuthBloc(userSignUp: serviceLocator()),);
}