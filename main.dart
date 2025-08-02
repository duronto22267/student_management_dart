// A. Define the Role Interface
abstract class Role {
  void displayRole();
}

// B. Person Class implementing Role Interface
class Person implements Role {
  String name;
  int age;
  String address;
  Role? role;

  Person(this.name, this.age, this.address);

  String getName() => name;
  int getAge() => age;
  String getAddress() => address;

  @override
  void displayRole() {
    print("Role: Unknown");
  }
}

// C. Student Class
class Student extends Person {
  String studentID;
  String grade;
  List<int> courseScores;

  Student(
    String name,
    int age,
    String address,
    this.studentID,
    this.grade,
    this.courseScores,
  ) : super(name, age, address);

  @override
  void displayRole() {
    print("Role: Student");
  }

  double calculateAverageScore() {
    if (courseScores.isEmpty) return 0.0;
    int sum = courseScores.reduce((a, b) => a + b);
    return sum / courseScores.length;
  }
}

// D. Teacher Class
class Teacher extends Person {
  String teacherID;
  List<String> coursesTaught;

  Teacher(
    String name,
    int age,
    String address,
    this.teacherID,
    this.coursesTaught,
  ) : super(name, age, address);

  @override
  void displayRole() {
    print("Role: Teacher");
  }

  void displayCourses() {
    print("Courses Taught:");
    for (var course in coursesTaught) {
      print("- $course");
    }
  }
}

// E. StudentManagementSystem
void main() {
  // Creating a student instance
  var student = Student(
    "John Doe",
    20,
    "123 Main St",
    "S101",
    "A",
    [90, 85, 82],
  );

  print("Student Information:");
  student.displayRole();
  print("Name: ${student.getName()}");
  print("Age: ${student.getAge()}");
  print("Address: ${student.getAddress()}");
  print("Average Score: ${student.calculateAverageScore()}");

  print("\n");

  // Creating a teacher instance
  var teacher = Teacher(
    "Mrs. Smith",
    35,
    "456 Oak St",
    "T202",
    ["Math", "English", "Bangla"],
  );

  print("Teacher Information:");
  teacher.displayRole();
  print("Name: ${teacher.getName()}");
  print("Age: ${teacher.getAge()}");
  print("Address: ${teacher.getAddress()}");
  teacher.displayCourses();