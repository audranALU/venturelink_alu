import '../../../models/application_model.dart';
import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../repositories/application_repository.dart';

abstract class ApplicationState extends Equatable {
  const ApplicationState();

  @override
  List<Object?> get props => [];
}

class ApplicationInitial extends ApplicationState {}

class ApplicationLoading extends ApplicationState {}

class ApplicationLoaded extends ApplicationState {
  final List<ApplicationModel> applications;

  const ApplicationLoaded(this.applications);

  @override
  List<Object?> get props => [applications];
}

class ApplicationError extends ApplicationState {
  final String message;

  const ApplicationError(this.message);

  @override
  List<Object?> get props => [message];
}

class ApplicationCubit extends Cubit<ApplicationState> {
  final ApplicationRepository _repository;

  StreamSubscription<List<ApplicationModel>>? _subscription;

  ApplicationCubit(this._repository) : super(ApplicationInitial());

  void watchStudentApplications(String studentId) {
    emit(ApplicationLoading());

    _subscription?.cancel();

    _subscription =
        _repository.getStudentApplications(studentId).listen(
      (applications) {
        emit(ApplicationLoaded(applications));
      },
      onError: (_) {
        emit(
          const ApplicationError(
            'Unable to load applications.',
          ),
        );
      },
    );
  }

  Future<bool> apply(
    ApplicationModel application,
  ) async {
    try {
      await _repository.apply(application);
      return true;
    } catch (e) {
      if (e.toString().contains('already-applied')) {
        emit(
          const ApplicationError(
            'You already applied for this opportunity.',
          ),
        );
      } else {
        emit(
          const ApplicationError(
            'Application could not be submitted.',
          ),
        );
      }

      return false;
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}