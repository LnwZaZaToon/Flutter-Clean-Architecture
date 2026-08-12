
import 'package:flutter_project/core/error/failures.dart';
import 'package:flutter_project/core/usecase/usecase.dart';
import 'package:flutter_project/feature/blog/domain/entities/blog.dart';
import 'package:flutter_project/feature/blog/domain/respositories/blog_respository.dart';
import 'package:fpdart/src/either.dart';

class GetAllBlogs implements UseCase<List<Blog>,NoParams> {
  final BlogRespository blogRespository;

  GetAllBlogs(this.blogRespository);
  
  @override
  Future<Either<Failures, List<Blog>>> call(NoParams params)async {
    return await blogRespository.getAllBlogs();
  }

}