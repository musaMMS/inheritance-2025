// Abstract Base Class
abstract class Employee {
  final int id;
  final String name;
  final String designation;
  final String employeeType;

  Employee({
    required this.id,
    required this.name,
    required this.designation,
    required this.employeeType,
  });

  double getTotalSalary(); // Abstract method
}

// Basic Salaried Employee
class BasicSalariedEmployee extends Employee {
  final double monthlySalary;

  BasicSalariedEmployee({
    required int id,
    required String name,
    required String designation,
    required this.monthlySalary,
  }) : super(
    id: id,
    name: name,
    designation: designation,
    employeeType: "Basic",
  );

  @override
  double getTotalSalary() => monthlySalary;
}

// Hourly Salaried Employee
class HourlySalariedEmployee extends Employee {
  final int totalHour;
  final double hourlyRate;

  HourlySalariedEmployee({
    required int id,
    required String name,
    required String designation,
    required this.totalHour,
    required this.hourlyRate,
  }) : super(
    id: id,
    name: name,
    designation: designation,
    employeeType: "Hourly",
  );

  @override
  double getTotalSalary() => totalHour * hourlyRate;
}

// Commission Salaried Employee
class CommissionSalariedEmployee extends Employee {
  final double commissionRate;
  final double totalSale;

  CommissionSalariedEmployee({
    required int id,
    required String name,
    required String designation,
    required this.commissionRate,
    required this.totalSale,
  }) : super(
    id: id,
    name: name,
    designation: designation,
    employeeType: "Commissioned",
  );

  @override
  double getTotalSalary() => commissionRate * totalSale / 100;
}

void main() {
  // Employees list
  List<Employee> employees = [
    BasicSalariedEmployee(
      id: 1,
      name: "John Wick",
      designation: "Manager",
      monthlySalary: 75000,
    ),
    HourlySalariedEmployee(
      id: 2,
      name: "John Cena",
      designation: "Sales Executive",
      totalHour: 200,
      hourlyRate: 175,
    ),
    CommissionSalariedEmployee(
      id: 3,
      name: "Triple H",
      designation: "Insurance Agent",
      commissionRate: 20,
      totalSale: 800000,
    ),
  ];

  // Loop diye output list e save
  List<String> results = [];

  for (var emp in employees) {
    results.add(
        "${emp.name} - ${emp.designation} - ${emp.employeeType} - \$${emp.getTotalSalary()}");
  }

}
