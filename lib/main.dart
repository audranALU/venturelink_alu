import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'firebase_options.dart';
import 'repositories/application_repository.dart';
import 'repositories/auth_repository.dart';
import 'repositories/opportunity_repository.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/opportunities/cubit/opportunity_cubit.dart';
import 'features/applications/cubit/application_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final authRepository = AuthRepository();
  final opportunityRepository = OpportunityRepository();
  final applicationRepository = ApplicationRepository();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: opportunityRepository),
        RepositoryProvider.value(value: applicationRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthCubit(authRepository)..checkAuthStatus(),
          ),
          BlocProvider(
            create: (_) => OpportunityCubit(opportunityRepository),
          ),
          BlocProvider(
            create: (_) => ApplicationCubit(applicationRepository),
          ),
        ],
        child: const VentureLinkApp(),
      ),
    ),
  );
}