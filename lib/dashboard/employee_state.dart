/// Domain model: single employee (SRP – data only).
class EmployeeItem {
  final String id;
  final String name;
  const EmployeeItem({required this.id, required this.name});
}

/// State held by [EmployeeDetailsNotifier] (SRP – state shape only).
class EmployeeDetailsState {
  final List<EmployeeItem> employees;
  final bool isLoading;
  final String? error;
  const EmployeeDetailsState({
    this.employees = const [],
    this.isLoading = false,
    this.error,
  });

  EmployeeDetailsState copyWith({
    List<EmployeeItem>? employees,
    bool? isLoading,
    String? error,
  }) {
    return EmployeeDetailsState(
      employees: employees ?? this.employees,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}
