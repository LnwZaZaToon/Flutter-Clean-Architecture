import 'package:flutter_project/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:flutter_project/core/secretes/app_secretes.dart';
import 'package:flutter_project/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_project/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_project/feature/auth/domain/repository/auth_repository.dart';
import 'package:flutter_project/feature/auth/domain/usecases/current_user.dart';
import 'package:flutter_project/feature/auth/domain/usecases/user_login.dart';
import 'package:flutter_project/feature/auth/domain/usecases/user_sign_up.dart';
import 'package:flutter_project/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_project/feature/blog/data/datasources/blog_remote_data_source.dart';
import 'package:flutter_project/feature/blog/data/respositories/blog_repository_impl.dart';
import 'package:flutter_project/feature/blog/domain/respositories/blog_respository.dart';
import 'package:flutter_project/feature/blog/domain/usecases/get_all_blogs.dart';
import 'package:flutter_project/feature/blog/domain/usecases/upload_blog.dart';
import 'package:flutter_project/feature/blog/presentation/bloc/blog_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final serviceLocator = GetIt.instance;

Future<void> init_dependencies() async {
  _initAuth();
  _initBlog();
  final superbase = await Supabase.initialize(
    url: AppSecretes.supabaseUrl,
    anonKey: AppSecretes.supabaseAnnonKey,
  );
  serviceLocator.registerLazySingleton(() => superbase.client);
  serviceLocator.registerLazySingleton(() => AppUserCubit());
}

void _initAuth() {
  serviceLocator
    ..registerFactory<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(serviceLocator()),
    )
    ..registerFactory<AuthRepository>(
      () => AuthRepositoryImpl(serviceLocator()),
    )
    ..registerFactory(() => UserSignUp(serviceLocator()))
    ..registerFactory(() => UserLogin(serviceLocator()))
    ..registerFactory(() => CurrentUser(serviceLocator()))
    ..registerLazySingleton(
      () => AuthBloc(
        userSignUp: serviceLocator(),
        userLogin: serviceLocator(),
        currentUser: serviceLocator(),
        appUserCubit: serviceLocator(),
      ),
    );
}

void _initBlog() {
  serviceLocator
  ..registerFactory<BlogRemoteDataSource>(
    () => BlogRemoteDataSourceIpml(serviceLocator()),
  )
  ..registerFactory<BlogRespository>(
    () => BlogRepositoryImpl(serviceLocator()),
  )

  ..registerFactory(()=> UploadBlog(serviceLocator()))
  ..registerFactory(()=> GetAllBlogs(serviceLocator()))
  ..registerLazySingleton(()=> BlogBloc( uploadBlog: serviceLocator() , getAllBlog: serviceLocator()));
}
