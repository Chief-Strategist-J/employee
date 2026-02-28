import 'package:equatable/equatable.dart';

abstract class EmployeeEvent extends Equatable {
  const EmployeeEvent();

  @override
  List<Object?> get props => [];
}

class FetchEmployees extends EmployeeEvent {
  const FetchEmployees();
}

class RefreshEmployees extends EmployeeEvent {
  const RefreshEmployees();
}