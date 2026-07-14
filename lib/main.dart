import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'
    hide ChangeNotifierProvider;
import 'package:provider/provider.dart';

import 'app.dart';
import 'auth/repositories/auth_repository.dart';
import 'auth/viewmodels/auth_viewmodel.dart';
import 'core/services/app_bootstrap.dart';
import 'firebase_options.dart';
import 'user/repositories/user_repository.dart';
import 'user/viewmodels/user_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AppBootstrap.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewmodel(AuthRepository())),
        ChangeNotifierProvider(create: (_) => UserViewmodel(UserRepository())),
      ],
      child: const ProviderScope(child: DevJournalApp()),
    ),
  );
}
