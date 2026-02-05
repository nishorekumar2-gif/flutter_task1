import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_task1/core/domain/auth_repository.dart';
import 'package:flutter_task1/core/domain/employee_repository.dart';
import 'package:flutter_task1/data/repositories/auth_repository_impl.dart';
import 'package:flutter_task1/data/repositories/employee_repository_impl.dart';

/// Dependency Inversion: concrete implementations provided here;
/// features depend on abstractions (AuthRepository, EmployeeRepository).
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

final employeeRepositoryProvider = Provider<EmployeeRepository>((ref) {
  return EmployeeRepositoryImpl();
});
