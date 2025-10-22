import 'package:firebase_auth/firebase_auth.dart';
import 'package:python_vision_system_app/features/auth/data/models/user_model.dart';
import 'package:python_vision_system_app/features/auth/domain/usecases/login_usecase.dart';

import '../../../../core/errors/exceptions.dart';

abstract class AuthDatasource {

  Future<UserModel> login(LoginParams params);

}

class AuthDatasourceImpl extends AuthDatasource{

  FirebaseAuth auth;

  AuthDatasourceImpl({
    required this.auth,
  });

  @override
  Future<UserModel> login(LoginParams params) async {

    print(params);
    try {
      final userCredential = await auth.signInWithEmailAndPassword(
          email: params.email,
          password: params.password
      );

      if (userCredential.user != null) {
        UserModel user = UserModel(
          uid: userCredential.user!.uid,
          name: userCredential.user!.displayName ?? "",
          email: userCredential.user!.email!
        );
        return user;
      }


      throw ServerException(message: "Error asd");

    } on FirebaseAuthException catch (e) {

      print(e.message);

      String errorMessage = "Error desconocido";
      if (e.code == "user-not-found") {
        errorMessage = "Usuario no encontrado";
      } else if (e.code == "invalid-email") {
        errorMessage = "Email no válido";
      } else if (e.code == "user-disabled") {
        errorMessage = "Usuario deshabilitado";
      } else if (e.code == "wrong-password") {
        errorMessage = "Contraseña incorrecta";
      } else if (e.code == "too-many-requests") {
        errorMessage = "Demasiados intentos";
      }
      throw ServerException(message: errorMessage);
    }

  }

}