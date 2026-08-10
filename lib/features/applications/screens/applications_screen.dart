import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/cubit/auth_cubit.dart';
import '../cubit/application_cubit.dart';

class ApplicationsScreen extends StatefulWidget {
  const ApplicationsScreen({super.key});

  @override
  State<ApplicationsScreen> createState() =>
      _ApplicationsScreenState();
}

class _ApplicationsScreenState
    extends State<ApplicationsScreen> {
  @override
  void initState() {
    super.initState();

    final authState = context.read<AuthCubit>().state;

    if (authState is AuthAuthenticated) {
      context
          .read<ApplicationCubit>()
          .watchStudentApplications(authState.user.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Applications'),
      ),
      body: BlocBuilder<ApplicationCubit, ApplicationState>(
        builder: (context, state) {
          if (state is ApplicationLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is ApplicationError) {
            return Center(
              child: Text(state.message),
            );
          }

          if (state is ApplicationLoaded) {
            if (state.applications.isEmpty) {
              return const Center(
                child: Text(
                  'You have not applied for any opportunities yet.',
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.applications.length,
              itemBuilder: (context, index) {
                final application =
                    state.applications[index];

                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.all(16),
                    title: Text(
                      application.opportunityTitle,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding:
                          const EdgeInsets.only(top: 8),
                      child: Text(
                        'Applied: '
                        '${application.appliedAt.day}/'
                        '${application.appliedAt.month}/'
                        '${application.appliedAt.year}',
                      ),
                    ),
                    trailing: Chip(
                      label: Text(application.status),
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}