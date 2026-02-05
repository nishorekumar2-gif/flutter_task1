import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_task1/core/domain/employee_repository.dart';
import 'package:flutter_task1/core/di/app_providers.dart';
import 'package:flutter_task1/dashboard/employee_state.dart';

/// Single Responsibility: manages employee list state only.
/// Dependency Inversion: depends on [EmployeeRepository] abstraction.
class EmployeeDetailsNotifier extends StateNotifier<EmployeeDetailsState> {
  EmployeeDetailsNotifier(this._repository)
    : super(const EmployeeDetailsState(isLoading: true)) {
    loadEmployees();
  }
  final EmployeeRepository _repository;

  Future<void> loadEmployees() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final list = await _repository.getEmployees();
      state = state.copyWith(employees: list, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final employeeDetailsProvider =
    StateNotifierProvider<EmployeeDetailsNotifier, EmployeeDetailsState>((ref) {
      final repo = ref.watch(employeeRepositoryProvider);
      return EmployeeDetailsNotifier(repo);
    });
