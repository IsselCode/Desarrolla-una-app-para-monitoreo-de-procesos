import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:python_vision_system_app/features/auth/domain/entities/user_entity.dart';
import 'package:python_vision_system_app/features/auth/domain/usecases/login_usecase.dart';

import '../../../../core/errors/failures.dart';

class AuthProviderApp extends ChangeNotifier {

  LoginUsecase loginUsecase;

  AuthProviderApp({
    required this.loginUsecase
  });

  UserEntity? user;

  Future<Either<String, UserEntity>> login(String email, String password) async {

    LoginParams params = LoginParams(
      email: email,
      password: password
    );

    Either<Failure, UserEntity> usecase = await loginUsecase(params);

    return usecase.fold(
      (l) => Left( (l as ServerFailure).message ),
      (loginUser) {
        user = loginUser;
        return Right(user!);
      },
    );


  }

}