import 'dart:io';
import 'dart:convert';
import 'package:dart_basics_ya/models/student.dart';

void main() async {
  print('=== Dart Async Programming Demo ===');
  await demonstrateFutures();
  await demonstrateStreams();
  await demonstrateFileOperations();
}

// Симуляція API запиту
Future<String> fetchStudentData(String studentId) async {
  await Future.delayed(Duration(seconds: 1));
  return 'Student $studentId: Alice Koval, GPA: 3.8';
}

// Читання JSON-файлу
Future<List<Student>> loadStudentsFromFile(String filename) async {
  try {
    final file = File(filename);
    final contents = await file.readAsString();
    final List<dynamic> jsonList = jsonDecode(contents);
    return jsonList.map((json) => Student.fromJson(json)).toList();
  } catch (e) {
    print('Error loading students: $e');
    return [];
  }
}

// Запис JSON-файлу
Future<void> saveStudentsToFile(List<Student> students, String filename) async {
  final file = File(filename);
  final jsonList = students.map((s) => s.toJson()).toList();
  await file.writeAsString(jsonEncode(jsonList), flush: true);
  print('Saved ${students.length} students to $filename');
}

// Генерація Stream студентів
Stream<Student> studentStream() async* {
  List<Student> demoStudents = [
    Student(
      id: 'S001',
      firstName: 'Alice',
      lastName: 'Koval',
      birthDate: DateTime(2002, 5, 14),
    ),
    Student(
      id: 'S002',
      firstName: 'Bob',
      lastName: 'Melnyk',
      birthDate: DateTime(2001, 11, 30),
    ),
  ];

  for (var student in demoStudents) {
    await Future.delayed(Duration(milliseconds: 500));
    yield student;
  }
}

// Демонстрація Future.wait, error handling
Future<void> demonstrateFutures() async {
  print('\n--- Futures Demo ---');

  try {
    final results = await Future.wait([
      fetchStudentData('S001'),
      fetchStudentData('S002'),
    ]).timeout(Duration(seconds: 3));

    for (var result in results) {
      print(result);
    }
  } catch (e) {
    print('Error or timeout: $e');
  }
}

// Демонстрація Stream
Future<void> demonstrateStreams() async {
  print('\n--- Streams Demo ---');

  await for (var student in studentStream()) {
    print('Received: ${student.fullName}, Age: ${student.age}');
  }
}

// Демонстрація File I/O
Future<void> demonstrateFileOperations() async {
  print('\n--- File Operations Demo ---');

  List<Student> students = [
    Student(
      id: 'S003',
      firstName: 'Charlie',
      lastName: 'Bondar',
      birthDate: DateTime(2000, 3, 10),
      enrolledCourses: ['CS101'],
      grades: {'CS101': 88.0},
    ),
  ];

  const filename = 'students.json';

  await saveStudentsToFile(students, filename);
  final loaded = await loadStudentsFromFile(filename);

  print('Loaded students:');
  for (var s in loaded) {
    print(s);
  }
}