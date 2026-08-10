import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/opportunity_model.dart';
import '../../../repositories/opportunity_repository.dart';

abstract class OpportunityState extends Equatable {
  const OpportunityState();

  @override
  List<Object?> get props => [];
}

class OpportunityInitial extends OpportunityState {}

class OpportunityLoading extends OpportunityState {}

class OpportunityLoaded extends OpportunityState {
  final List<OpportunityModel> opportunities;

  const OpportunityLoaded(this.opportunities);

  @override
  List<Object?> get props => [opportunities];
}

class OpportunityError extends OpportunityState {
  final String message;

  const OpportunityError(this.message);

  @override
  List<Object?> get props => [message];
}

class OpportunityCubit extends Cubit<OpportunityState> {
  final OpportunityRepository _repository;

  StreamSubscription<List<OpportunityModel>>? _subscription;

  OpportunityCubit(this._repository) : super(OpportunityInitial());

  void watchOpportunities() {
    emit(OpportunityLoading());

    _subscription?.cancel();

    _subscription = _repository.getOpportunities().listen(
      (opportunities) {
        emit(OpportunityLoaded(opportunities));
      },
      onError: (error) {
        emit(
          OpportunityError(
            'Unable to load opportunities.',
          ),
        );
      },
    );
  }

  Future<void> createOpportunity(
    OpportunityModel opportunity,
  ) async {
    try {
      await _repository.createOpportunity(opportunity);
    } catch (e) {
      emit(
        const OpportunityError(
          'Could not create opportunity.',
        ),
      );
    }
  }

  Future<void> deleteOpportunity(String id) async {
    try {
      await _repository.deleteOpportunity(id);
    } catch (e) {
      emit(
        const OpportunityError(
          'Could not delete opportunity.',
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}