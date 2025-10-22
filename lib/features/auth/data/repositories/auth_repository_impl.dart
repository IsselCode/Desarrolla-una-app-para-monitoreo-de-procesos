import 'package:dartz/dartz.dart';
import 'package:python_vision_system_app/core/errors/exceptions.dart';
import 'package:python_vision_system_app/core/errors/failures.dart';
import 'package:python_vision_system_app/features/auth/data/datasources/auth_datasource.dart';
import 'package:python_vision_system_app/features/auth/domain/entities/user_entity.dart';
import 'package:python_vision_system_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:python_vision_system_app/features/auth/domain/usecases/login_usecase.dart';

class AuthRepositoryImpl implements AuthRepository{

  AuthDatasource authDatasource;

  AuthRepositoryImpl({
    required this.authDatasource
  });

  @override
  Future<Either<Failure, UserEntity>> login(LoginParams params) async {

    try {

      UserEntity entity = await authDatasource.login(params);
      return Right(entity);

    } on ServerException catch (e){

      return Left(ServerFailure(message: e.message));

    }

  }

}