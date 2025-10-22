import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:python_vision_system_app/features/auth/domain/entities/user_entity.dart';
import 'package:python_vision_system_app/features/auth/presentation/provider/auth_provider.dart';

import '../../../../../production_lines/view/product_line_screen.dart';
import '../../../widgets/neumorphist_button.dart';
import '../../../widgets/neumorphist_input.dart';

class LoginForm extends StatelessWidget {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  LoginForm({super.key});

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    AuthProviderApp authProviderApp = context.read();

    return Form(
      key: _formkey,
      child: Column(
          children: [

            /// Correo
            NeumorphistInput(
              hintText: "Correo",
              controller: emailController,
            ),

            const SizedBox(height: 20,),

            /// Contraseña
            NeumorphistInput(
              validator: (value) {
                if (value!.isEmpty) return "El campo está vacío";
              },
              hintText: "Contraseña",
              controller: passwordController,
            ),

            const SizedBox(height: 40,),

            /// Bóton de ingreso
            NeumorphistButton(
              onTap: () async {

                if (!_formkey.currentState!.validate()){
                  return;
                }

                Either<String, UserEntity> response = await authProviderApp.login(
                    emailController.text,
                    passwordController.text
                );

                response.fold(
                  (l) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l))),
                  (r) => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProductLineScreen(),)),
                );

              },
            )

          ],
        )
    );
  }
}
