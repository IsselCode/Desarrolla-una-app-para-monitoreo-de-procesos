import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:python_vision_system_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:python_vision_system_app/features/auth/presentation/screens/login_screen/screen.dart';
import 'package:python_vision_system_app/features/production_lines/controller/lines_state.dart';

import 'inject_dependencies/inject_container.dart';

/// PRUEBAS
/// PRUEBAS
/// PRUEBAS
/// PRUEBAS
/// PRUEBAS
Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await injectContainer();

  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (context) => FirebaseFirestore.instance,),
        ChangeNotifierProvider(create: (context) => AuthProviderApp(loginUsecase: locator()),),
        ChangeNotifierProvider(create: (context) => LinesState(firestore: context.read())..getAllLines(),)
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyanAccent),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}



