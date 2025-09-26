import 'package:dart_basics_ya/models/student.dart';
import 'package:dart_basics_ya/models/university.dart';
import 'package:dart_basics_ya/models/course.dart';

void main() {
  print('=== University Management System Demo ===');
  runUniversityDemo();
}

void runUniversityDemo() {
  // 1. Створення університету
  University uni = University(name: 'Kyiv Tech');

  // 2. Додавання студентів
  Student alice = Student(
    id: 'S001',
    firstName: 'Alice',
    lastName: 'Koval',
    birthDate: DateTime(2002, 5, 14),
  );

  Student bob = Student(
    id: 'S002',
    firstName: 'Bob',
    lastName: 'Melnyk',
    birthDate: DateTime(2001, 11, 30),
  );

  uni.addStudent(alice);
  uni.addStudent(bob);

  // 3. Додавання професора
  Professor prof = Professor(
    id: 'P001',
    firstName: 'Dr.',
    lastName: 'Shevchenko',
    birthDate: DateTime(1980, 3, 22),
    department: 'Computer Science',
    salary: 45000,
    taughtCourses: ['CS101', 'CS102'],
  );

  Course cs101 = Course(
    id: 'CS101',
    name: 'Intro to Programming',
    description: 'Basics of Dart and OOP',
    credits: 3,
    instructor: prof.fullName,
  );

  Course cs102 = Course(
    id: 'CS102',
    name: 'Data Structures',
    description: 'Lists, Maps, Trees',
    credits: 4,
    instructor: prof.fullName,
    prerequisites: ['CS101'],
  );

  uni.courses.addAll([cs101, cs102]);

  // 5. Запис студентів на курси
  alice.enrollInCourse('CS101');
  bob.enrollInCourse('CS101');
  bob.enrollInCourse('CS102'); // Bob already knows CS101

  // 6. Додавання оцінок
  alice.addGrade('CS101', 85.0);
  bob.addGrade('CS101', 78.0);
  bob.addGrade('CS102', 92.0);

  // 7. Виведення статистики
  print('\n--- Students ---');
  for (var student in uni.students) {
    print(student);
    print('Passed courses: ${student.getPassedCourses()}');
  }

  print('\n--- Courses ---');
  for (var course in uni.courses) {
    print(course);
    print('Has prerequisites: ${course.hasPrerequisites()}');
    print('Can Alice enroll: ${course.canStudentEnroll(alice)}');
  }

  print('\n--- University Statistics ---');
  print(uni.generateStatistics());
}
