import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:python_vision_system_app/core/errors/failures.dart';
import 'package:python_vision_system_app/features/auth/domain/entities/user_entity.dart';
import 'package:python_vision_system_app/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {

  AuthRepository authRepository;

  LoginUsecase({
    required this.authRepository
  });

  Future<Either<Failure, UserEntity>> call(LoginParams params) async {
    return await authRepository.login(params);
  }

}

class LoginParams extends Equatable {

  String email;
  String password;

  LoginParams({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];

}
