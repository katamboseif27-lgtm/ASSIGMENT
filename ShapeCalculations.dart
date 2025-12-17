 //GROUP 04 
 //NAME                          REG NO  
 /*SEIF KATAMBO KOMBO          BIT/E/2023/0018
  OMNES CYPRIAN                BIT/D/2023/0008
  FREDRICK  SHIGERA            BIT/E/2023/0007
  */



import 'dart:io';

// ================= ABSTRACT SHAPE =================
abstract class Shape {
  double calculateArea();
}

// ================= CIRCLE =================
class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double calculateArea() {
    return 3.14 * radius * radius;
  }
}

// ================= RECTANGLE =================
class Rectangle extends Shape {
  double length;
  double width;

  Rectangle(this.length, this.width);

  @override
  double calculateArea() {
    return length * width;
  }
}

// ================= TRIANGLE =================
class Triangle extends Shape {
  double base;
  double height;

  Triangle(this.base, this.height);

  @override
  double calculateArea() {
    return 0.5 * base * height;
  }
}

// ================= MAIN PROGRAM =================
void main() {
  print("=== SHAPE AREA CALCULATOR ===");
  print("1. Circle");
  print("2. Rectangle");
  print("3. Triangle");

  stdout.write("Choose a shape (1–3): ");
  int choice = int.parse(stdin.readLineSync()!);

  Shape shape;

  if (choice == 1) {
    stdout.write("Enter radius: ");
    double radius = double.parse(stdin.readLineSync()!);
    shape = Circle(radius);

  } else if (choice == 2) {
    stdout.write("Enter length: ");
    double length = double.parse(stdin.readLineSync()!);

    stdout.write("Enter width: ");
    double width = double.parse(stdin.readLineSync()!);

    shape = Rectangle(length, width);

  } else if (choice == 3) {
    stdout.write("Enter base: ");
    double base = double.parse(stdin.readLineSync()!);

    stdout.write("Enter height: ");
    double height = double.parse(stdin.readLineSync()!);

    shape = Triangle(base, height);

  } else {
    print("Invalid choice ❌");
    return;
  }

  print("\nCalculated Area: ${shape.calculateArea()}");
}
