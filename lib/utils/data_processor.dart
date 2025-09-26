import 'package:dart_basics_ya/models/student.dart';
import 'package:dart_basics_ya/models/university.dart';

class DataProcessor {
  // === Lists ===
  static List<int> filterEvenNumbers(List<int> numbers) {
    return numbers.where((n) => n % 2 == 0).toList();
  }

  static Map<String, int> countWords(String text) {
    final words = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty);

    final Map<String, int> wordCount = {};
    for (var word in words) {
      wordCount[word] = (wordCount[word] ?? 0) + 1;
    }
    return wordCount;
  }

  static List<Map<String, dynamic>> sortStudentsByGPA(List<Student> students) {
    final sorted = [...students]..sort((a, b) => b.gpa.compareTo(a.gpa));
    return sorted
        .map((s) => {
      'id': s.id,
      'name': s.fullName,
      'gpa': s.gpa,
    })
        .toList();
  }

  // === Sets ===
  static Set<String> getUniqueSkills(List<Student> students) {
    final Set<String> skills = {};
    for (var student in students) {
      skills.addAll(student.skills);
    }
    return skills;
  }

  static Set<String> findCommonCourses(List<Student> students) {
    if (students.isEmpty) return {};

    Set<String> common = students.first.enrolledCourses.toSet();
    for (var student in students.skip(1)) {
      common = common.intersection(student.enrolledCourses.toSet());
    }
    return common;
  }

  // === Maps ===
  static Map<String, List<Student>> groupStudentsByYear(List<Student> students) {
    final Map<String, List<Student>> grouped = {};
    for (var student in students) {
      final year = student.birthDate.year.toString();
      grouped.putIfAbsent(year, () => []).add(student);
    }
    return grouped;
  }

  static Map<String, double> calculateAverageGradesByCourse(List<Student> students) {
    final Map<String, List<double>> courseGrades = {};

    for (var student in students) {
      student.grades.forEach((courseId, grade) {
        courseGrades.putIfAbsent(courseId, () => []).add(grade);
      });
    }

    final Map<String, double> averages = {};
    courseGrades.forEach((courseId, grades) {
      final avg = grades.reduce((a, b) => a + b) / grades.length;
      averages[courseId] = double.parse(avg.toStringAsFixed(2));
    });

    return averages;
  }

  // === Advanced ===
  static List<Map<String, dynamic>> generateReport(University university) {
    return university.students.map((student) {
      return {
        'id': student.id,
        'name': student.fullName,
        'age': student.age,
        'gpa': student.gpa,
        'passedCourses': student.getPassedCourses(),
      };
    }).toList();
  }
}