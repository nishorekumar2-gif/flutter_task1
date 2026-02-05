import 'package:flutter_task1/core/domain/employee_repository.dart';
import 'package:flutter_task1/dashboard/employee_state.dart';

/// Concrete implementation of [EmployeeRepository].
/// Open/Closed: new data sources can be added by implementing the interface.
class EmployeeRepositoryImpl implements EmployeeRepository {
  EmployeeRepositoryImpl();

  @override
  Future<List<EmployeeItem>> getEmployees() async {
    // Simulate async fetch; in real app this would be API/DB.
    return [
      const EmployeeItem(id: 'Emp001', name: 'Employee Name1'),
      const EmployeeItem(id: 'Emp002', name: 'Employee Name2'),
      const EmployeeItem(id: 'Emp003', name: 'Employee Name3'),
      const EmployeeItem(id: 'Emp004', name: 'Employee Name4'),
      const EmployeeItem(id: 'Emp005', name: 'Employee Name5'),
      const EmployeeItem(id: 'Emp006', name: 'Employee Name6'),
    ];
  }
}
