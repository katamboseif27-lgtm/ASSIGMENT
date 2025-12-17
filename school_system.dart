 //GROUP 04 
 //NAME                          REG NO  
 /*SEIF KATAMBO KOMBO          BIT/E/2023/0018
  OMNES CYPRIAN                BIT/D/2023/0008
  FREDRICK  SHIGERA            BIT/E/2023/0007
  */




// Student Class (Blueprint)
class Student {
  String name;
  String registrationNumber;
  String course;
  int yearOfStudy;

  // Constructor
  Student(this.name, this.registrationNumber, this.course, this.yearOfStudy);

  // Method to display student details
  void displayDetails() {
    print("Student Name: $name");
    print("Registration Number: $registrationNumber");
    print("Course: $course");
    print("Year of Study: $yearOfStudy");
  }
}

void main() {
  // Creating objects (instances) of the Student class
  Student student1 = Student(
    "Seif Katambo",
    "BIT2023/0018",
    "Bachelor of Information Technology",
    3,
  );

  Student student2 = Student(
    "Omnec Cyprian",
    "BIT2023/0008",
    "Bachelor of Information Technology",
    3,
  );

  // Using the objects
  student1.displayDetails();
  print("--------------------");
  student2.displayDetails();
}
