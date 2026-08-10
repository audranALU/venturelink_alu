import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:venturelink_alu/app.dart';
import 'package:venturelink_alu/firebase_options.dart';
import 'package:venturelink_alu/repositories/application_repository.dart';
import 'package:venturelink_alu/repositories/auth_repository.dart';
import 'package:venturelink_alu/repositories/opportunity_repository.dart';
import 'package:venturelink_alu/features/auth/cubit/auth_cubit.dart';
import 'package:venturelink_alu/features/opportunities/cubit/opportunity_cubit.dart';
import 'package:venturelink_alu/features/applications/cubit/application_cubit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('VentureLink app starts', (WidgetTester tester) async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    final authRepository = AuthRepository();
    final opportunityRepository = OpportunityRepository();
    final applicationRepository = ApplicationRepository();

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider.value(value: authRepository),
          RepositoryProvider.value(value: opportunityRepository),
          RepositoryProvider.value(value: applicationRepository),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => AuthCubit(authRepository),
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

    await tester.pumpAndSettle();

    expect(find.byType(VentureLinkApp), findsOneWidget);
  });
}