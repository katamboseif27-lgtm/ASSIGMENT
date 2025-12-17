 //GROUP 04 
 //NAME                          REG NO  
 /*SEIF KATAMBO KOMBO          BIT/E/2023/0018
  OMNES CYPRIAN                BIT/D/2023/0008
  FREDRICK  SHIGERA            BIT/E/2023/0007
  */


// Parent class
class Employee {
  String name;
  int id;
  double salary;
  
  Employee(this.name, this.id, this.salary);
  
  void work() {
    print('$name is working');
  }
  
  void showInfo() {
    print('$name (ID: $id) - Salary: \$$salary');
  }
}

// Manager class
class Manager extends Employee {
  String department;
  
  Manager(String name, int id, double salary, this.department)
      : super(name, id, salary);
  
  void manageTeam() {
    print('$name manages the $department department');
  }
}

// Developer class
class Developer extends Employee {
  String language;
  
  Developer(String name, int id, double salary, this.language)
      : super(name, id, salary);
  
  void code() {
    print('$name is writing code in $language');
  }
}

// Main function - ENTRY POINT
void main() {
  print('=== EMPLOYEE MANAGEMENT SYSTEM ===\n');
  
  // Create Fred as a Manager
  Manager fred = Manager('Fred', 101, 85000, 'Engineering');
  
  // Create Katambo as a Developer
  Developer katambo = Developer('Katambo', 102, 75000, 'Dart');
  
  // Show their details
  print('1. Employee Information:');
  fred.showInfo();
  katambo.showInfo();
  
  print('\n2. Daily Activities:');
  fred.work();
  fred.manageTeam();
  
  katambo.work();
  katambo.code();
  
  print('\n3. Team Meeting (Polymorphism):');
  List<Employee> team = [fred, katambo];
  
  for (var employee in team) {
    print('${employee.name} says:');
    employee.work();
  }
  
  print('\n=== SYSTEM END ===');
} 