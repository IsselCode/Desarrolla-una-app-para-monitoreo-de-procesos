import 'package:python_vision_system_app/features/auth/data/datasources/auth_datasource.dart';
import 'package:python_vision_system_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:python_vision_system_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:python_vision_system_app/features/auth/domain/usecases/login_usecase.dart';

import 'inject_container.dart';

/// Casos de uso
/// Repositorios
/// Datasources
/// Core
/// External

Future<void> init() async {
  
  // Casos de uso
  locator.registerLazySingleton(() => LoginUsecase(authRepository: locator()));

  // Repositorios
  locator.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(authDatasource: locator()));
      
  // Data sources
  locator.registerSingleton<AuthDatasource>(AuthDatasourceImpl(auth: locator()));

}