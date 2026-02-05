import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_task1/dashboard/employee_notifier.dart';
import 'package:flutter_task1/dashboard/employee_state.dart';

/// Single Responsibility: builds the employee list UI only.
/// Data comes from [employeeDetailsProvider] (no mutation in build).
class EmployeeListScreen extends ConsumerWidget {
  const EmployeeListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(employeeDetailsProvider);

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.error != null) {
      return Center(child: Text('Error: ${state.error}'));
    }

    final employees = state.employees;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: employees.length,
          itemBuilder: (context, index) {
            final item = employees[index];
            return Text(
              'Item : ${item.name} ${item.id}',
              style: const TextStyle(color: Colors.black, fontSize: 15),
            );
          },
        ),
      ),
    );
  }
}
