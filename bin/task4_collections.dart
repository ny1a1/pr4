void main() {
  print('=== Dart Collections & Data Processing Demo ===');
  demonstrateLists();
  demonstrateSets();
  demonstrateMaps();
  demonstrateAdvancedOperations();
}

void demonstrateLists() {
  print('\n--- List Operations ---');

  List<int> numbers = [5, 2, 9, 1, 6];

  print('Original: $numbers');

  // map: квадрат кожного числа
  var squared = numbers.map((n) => n * n).toList();
  print('Squared: $squared');

  // where: парні числа
  var even = numbers.where((n) => n % 2 == 0).toList();
  print('Even: $even');

  // fold: сума всіх чисел
  var sum = numbers.fold(0, (prev, curr) => prev + curr);
  print('Sum via fold: $sum');

  // reduce: максимум
  var max = numbers.reduce((a, b) => a > b ? a : b);
  print('Max via reduce: $max');

  // sort
  var sorted = [...numbers]..sort();
  print('Sorted: $sorted');
}

void demonstrateSets() {
  print('\n--- Set Operations ---');

  Set<String> setA = {'Dart', 'Flutter', 'Firebase'};
  Set<String> setB = {'Flutter', 'React', 'Node.js'};

  print('Set A: $setA');
  print('Set B: $setB');

  // union
  var union = setA.union(setB);
  print('Union: $union');

  // intersection
  var intersection = setA.intersection(setB);
  print('Intersection: $intersection');

  // difference
  var difference = setA.difference(setB);
  print('Difference (A - B): $difference');
}

void demonstrateMaps() {
  print('\n--- Map Operations ---');

  Map<String, int> scores = {
    'Alice': 85,
    'Bob': 92,
    'Charlie': 78,
  };

  print('Original scores: $scores');

  // map transformation: підвищити всі оцінки на 5
  var boosted = scores.map((name, score) => MapEntry(name, score + 5));
  print('Boosted scores: $boosted');

  // grouping: оцінки по категоріях
  Map<String, String> categories = {};
  scores.forEach((name, score) {
    categories[name] = score >= 90
        ? 'Excellent'
        : score >= 80
        ? 'Good'
        : 'Average';
  });
  print('Categories: $categories');
}

void demonstrateAdvancedOperations() {
  print('\n--- Advanced Data Transformations ---');

  List<Map<String, dynamic>> students = [
    {'name': 'Alice', 'gpa': 3.8, 'courses': ['CS101', 'CS102']},
    {'name': 'Bob', 'gpa': 3.2, 'courses': ['CS101']},
    {'name': 'Charlie', 'gpa': 4.0, 'courses': ['CS102', 'CS103']},
  ];

  // custom sorting by GPA
  var sorted = [...students]..sort((a, b) => (b['gpa'] as double).compareTo(a['gpa'] as double));
  print('Sorted by GPA:');
  for (var s in sorted) {
    print('${s['name']} - GPA: ${s['gpa']}');
  }

  // nested transformation: список усіх курсів
  var allCourses = students
      .expand((s) => s['courses'] as List<String>)
      .toSet()
      .toList();
  print('All unique courses: $allCourses');
}