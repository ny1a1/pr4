void main() {
  print('=== Dart Variables & Types Demo ===');
  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();
}

void demonstrateNumbers() {
  print('\n--- Numbers ---');

  int a = 10;
  double b = 3.5;
  num c = a + b;

  print('int: $a');
  print('double: $b');
  print('num (a + b): $c');

  // Математичні операції
  print('a * b = ${a * b}');
  print('a ~/ b = ${a ~/ b}'); // цілочисельне ділення
  print('a % 3 = ${a % 3}');

  // Type conversion
  String str = b.toStringAsFixed(1);
  int parsed = int.parse('42');
  print('Converted double to string: $str');
  print('Parsed string to int: $parsed');
}

void demonstrateStrings() {
  print('\n--- Strings ---');

  String name = 'Oscar';
  String greeting = 'Hello, $name!';
  String multiLine = '''
This is a
multi-line string
with "quotes" and \$variables.
''';

  print('Interpolated: $greeting');
  print('Multi-line:\n$multiLine');

  // String methods
  print('Length: ${name.length}');
  print('Uppercase: ${name.toUpperCase()}');
  print('Contains "sc": ${name.contains('sc')}');
}

void demonstrateBooleans() {
  print('\n--- Booleans ---');

  bool isStudent = true;
  bool isAdmin = false;

  print('isStudent: $isStudent');
  print('isAdmin: $isAdmin');

  // Логіка
  print('isStudent && isAdmin: ${isStudent && isAdmin}');
  print('!isAdmin: ${!isAdmin}');

  // Умовні вирази
  int score = 85;
  String result = score >= 60 ? 'Passed' : 'Failed';
  print('Result: $result');
}

void demonstrateCollections() {
  print('\n--- Collections ---');

  List<String> fruits = ['apple', 'banana', 'cherry'];
  Set<int> numbers = {1, 2, 3};
  Map<String, int> ages = {'Alice': 20, 'Bob': 22};

  print('List: $fruits');
  print('Set (unique): $numbers');
  print('Map: $ages');

  // Методи
  fruits.add('date');
  numbers.remove(2);
  ages['Charlie'] = 25;

  print('Updated List: $fruits');
  print('Updated Set: $numbers');
  print('Updated Map: $ages');
}

void demonstrateNullSafety() {
  print('\n--- Null Safety ---');

  String? nullableName = null;
  print('nullableName == null: ${nullableName == null}');

  // Null-aware operators
  String name = nullableName ?? 'Default';
  print('Name with fallback: $name');

  // late variables
  late String initializedLater;
  initializedLater = 'I was set after declaration';
  print('Late variable: $initializedLater');

  // required parameters — приклад у класах або функціях
}

void demonstrateVariables() {
  print('=== Dart Variables & Types Demo ===');
  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();
}
