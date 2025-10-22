import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';
import 'auth_injection.dart' as auth;

import '../firebase_options.dart';

GetIt locator = GetIt.instance;

Future<void> injectContainer() async {

  // External
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform,);
  FirebaseAuth authentication = FirebaseAuth.instance;

  locator.registerLazySingleton(() => authentication);

  // Features
  await auth.init();

}