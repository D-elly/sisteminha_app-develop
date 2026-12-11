import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_widget.dart';
import 'core/auth/sisteminha_app_auth_provider.dart';
import 'core/logger/app_logger.dart';
import 'repositories/multiplier/multiplier_repository.dart';
import 'repositories/multiplier/multiplier_repository_impl.dart';
import 'repositories/sisteminha/sisteminha_repository.dart';
import 'repositories/sisteminha/sisteminha_repository_impl.dart';
import 'repositories/user/user_repository.dart';
import 'repositories/user/user_repository_impl.dart';
import 'services/multiplier/multiplier_service.dart';
import 'services/multiplier/multiplier_service_impl.dart';
import 'services/sisteminha/sisteminha_service.dart';
import 'services/sisteminha/sisteminha_service_impl.dart';
import 'services/user/user_service.dart';
import 'services/user/user_service_impl.dart';

class AppModule extends StatelessWidget {
  const AppModule({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(
          create: (_) => FirebaseAuth.instance,
        ),
        Provider(
          create: (_) => FirebaseFirestore.instance,
        ),
        Provider(
          create: (_) => FirebaseStorage.instance,
        ),
        Provider(
          create: (_) => AppLogger(),
        ),
        Provider<UserRepository>(
          create: (context) => UserRepositoryImpl(
            firebaseAuth: context.read(),
            firebaseFirestore: context.read(),
            firebaseStorage: context.read(),
            logger: context.read(),
          ),
        ),
        Provider<UserService>(
          create: (context) => UserServiceImpl(userRepository: context.read()),
        ),
        Provider<SisteminhaRepository>(
          create: (context) => SisteminhaRepositoryImpl(
            firebaseFirestore: context.read(),
            logger: context.read(),
          ),
        ),
        Provider<SisteminhaService>(
          create: (context) => SisteminhaServiceImpl(
            sisteminhaRepository: context.read(),
          ),
        ),
        Provider<MultiplierRepository>(
          create: (context) => MultiplierRepositoryImpl(
            firebaseFirestore: context.read(),
            logger: context.read(),
          ),
        ),
        Provider<MultiplierService>(
          create: (context) => MultiplierServiceImpl(
            multiplierRepository: context.read(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => SisteminhaAppAuthProvider(
            firebaseAuth: context.read(),
            userService: context.read(),
            firebaseFirestore: context.read(),
            logger: context.read(),
          )..loadListener(),
          lazy: false,
        ),
      ],
      child: const AppWidget(),
    );
  }
}
