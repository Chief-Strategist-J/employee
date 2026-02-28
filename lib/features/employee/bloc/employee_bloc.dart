import 'package:employee/features/employee/bloc/employee_event.dart';
import 'package:employee/features/employee/bloc/employee_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/employee_repository.dart';

import '../model/employee_model.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final EmployeeRepository repository;

  EmployeeBloc(this.repository)
      : super(
    const EmployeeState(
      status: EmployeeStatus.initial,
      employees: [],
      errorMessage: '',
    ),
  ) {
    on<FetchEmployees>(_onFetchEmployees);
    on<RefreshEmployees>(_onRefreshEmployees);
  }

  Future<void> _onFetchEmployees(
      FetchEmployees event,
      Emitter<EmployeeState> emit,
      ) async {
    emit(
      const EmployeeState(
        status: EmployeeStatus.loading,
        employees: [],
        errorMessage: '',
      ),
    );

    try {
      final List<Employee> employees =
      await repository.fetchEmployees();

      emit(
        EmployeeState(
          status: employees.isEmpty
              ? EmployeeStatus.empty
              : EmployeeStatus.success,
          employees: employees,
          errorMessage: '',
        ),
      );
    } catch (e) {
      emit(
        EmployeeState(
          status: EmployeeStatus.failure,
          employees: const [],
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshEmployees(
      RefreshEmployees event,
      Emitter<EmployeeState> emit,
      ) async {
    try {
      final List<Employee> employees =
      await repository.fetchEmployees();

      emit(
        EmployeeState(
          status: employees.isEmpty
              ? EmployeeStatus.empty
              : EmployeeStatus.success,
          employees: employees,
          errorMessage: '',
        ),
      );
    } catch (e) {
      emit(
        EmployeeState(
          status: EmployeeStatus.failure,
          employees: const [],
          errorMessage: e.toString(),
        ),
      );
    }
  }
}