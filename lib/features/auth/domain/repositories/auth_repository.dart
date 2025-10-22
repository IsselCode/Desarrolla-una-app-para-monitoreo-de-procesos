import 'package:dartz/dartz.dart';
import 'package:python_vision_system_app/core/errors/failures.dart';
import 'package:python_vision_system_app/features/auth/domain/entities/user_entity.dart';
import 'package:python_vision_system_app/features/auth/domain/usecases/login_usecase.dart';

abstract class AuthRepository {

  Future<Either<Failure, UserEntity>> login(LoginParams params);

}