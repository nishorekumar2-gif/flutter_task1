import 'package:flutter_task1/dashboard/employee_state.dart';

/// Dependency Inversion: employee list depends on this abstraction,
/// not on hardcoded data or a specific data source.
abstract interface class EmployeeRepository {
  Future<List<EmployeeItem>> getEmployees();
}
