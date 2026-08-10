import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/opportunity_model.dart';
import '../../auth/cubit/auth_cubit.dart';
import '../cubit/opportunity_cubit.dart';
import '../../../widgets/opportunity_card.dart';
import 'create_opportunity_screen.dart';

class OpportunitiesScreen extends StatefulWidget {
  const OpportunitiesScreen({super.key});

  @override
  State<OpportunitiesScreen> createState() =>
      _OpportunitiesScreenState();
}

class _OpportunitiesScreenState
    extends State<OpportunitiesScreen> {
  final _searchController = TextEditingController();

  String _search = '';

  @override
  void initState() {
    super.initState();

    context.read<OpportunityCubit>().watchOpportunities();

    _searchController.addListener(() {
      setState(() {
        _search = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state;

    final isStartup =
        authState is AuthAuthenticated &&
        authState.user.role == 'startup';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Opportunities'),
        actions: [
          if (isStartup)
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const CreateOpportunityScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search opportunities...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<OpportunityCubit, OpportunityState>(
              builder: (context, state) {
                if (state is OpportunityLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state is OpportunityError) {
                  return Center(
                    child: Text(state.message),
                  );
                }

                if (state is OpportunityLoaded) {
                  final opportunities =
                      state.opportunities.where((opportunity) {
                    final text =
                        '${opportunity.title} '
                        '${opportunity.startupName} '
                        '${opportunity.category}'
                        .toLowerCase();

                    return text.contains(_search);
                  }).toList();

                  if (opportunities.isEmpty) {
                    return const Center(
                      child: Text(
                        'No opportunities found.',
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: opportunities.length,
                    itemBuilder: (context, index) {
                      final opportunity = opportunities[index];

                      return OpportunityCard(
                        opportunity: opportunity,
                        onDelete: isStartup
                            ? () => _deleteOpportunity(
                                  opportunity,
                                )
                            : null,
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  void _deleteOpportunity(
    OpportunityModel opportunity,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete opportunity?'),
          content: const Text(
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                context
                    .read<OpportunityCubit>()
                    .deleteOpportunity(opportunity.id);
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}