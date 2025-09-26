import 'student.dart';

class Course {
  final String id;
  final String name;
  final String description;
  final int credits;
  final String instructor;
  final List<String> prerequisites;

  Course({
    required this.id,
    required this.name,
    required this.description,
    required this.credits,
    required this.instructor,
    List<String>? prerequisites,
  }) : prerequisites = prerequisites ?? [];

  bool hasPrerequisites() {
    return prerequisites.isNotEmpty;
  }

  bool canStudentEnroll(Student student) {
    // Студент може записатися, якщо виконав усі prerequisites
    return prerequisites.every((courseId) => student.enrolledCourses.contains(courseId));
  }

  @override
  String toString() {
    return 'Course: $name (ID: $id), Credits: $credits, Instructor: $instructor';
  }
}