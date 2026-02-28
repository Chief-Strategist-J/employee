import 'package:employee/features/employee/model/employee_model.dart';
import 'package:equatable/equatable.dart';

enum EmployeeStatus {
  initial,
  loading,
  success,
  empty,
  failure,
}

class EmployeeState extends Equatable
{
  final EmployeeStatus status;
  final List<Employee> employees;
  final String errorMessage;

  const EmployeeState({
    required this.status,
    required this.employees,
    required this.errorMessage,
  });

  @override
  List<Object?> get props => [
    status,
    employees,
    errorMessage,
  ];
}