void main() {
  print('=== Dart Functions Demo ===');

  testBasicFunctions();
  testAdvancedFunctions();
  testFunctionalProgramming();
}

// 1. Звичайні функції з різними параметрами
int calculateSum(int a, int b) {
  return a + b;
}

double calculateAverage(List<double> numbers) {
  if (numbers.isEmpty) return 0.0;
  double sum = numbers.reduce((a, b) => a + b);
  return double.parse((sum / numbers.length).toStringAsFixed(2));
}

// 2. Функції з optional та named parameters
String formatName(String firstName, String lastName,
    {String? middleName, bool uppercase = false}) {
  String fullName = middleName == null
      ? '$firstName $lastName'
      : '$firstName $middleName $lastName';

  return uppercase ? fullName.toUpperCase() : fullName;
}

// 3. Anonymous functions та closures
void testFunctionalProgramming() {
  List<int> numbers = [1, 2, 3, 4, 5];

  print('Original: $numbers');

  // map
  var squared = numbers.map((n) => n * n).toList();
  print('Squared: $squared');

  // where
  var even = numbers.where((n) => n % 2 == 0).toList();
  print('Even: $even');

  // fold
  var sum = numbers.fold(0, (prev, curr) => prev + curr);
  print('Sum via fold: $sum');

  // closure
  Function multiplier(int factor) {
    return (int x) => x * factor;
  }

  var triple = multiplier(3);
  print('Triple of 4: ${triple(4)}'); // 12
}

// 4. Recursive functions
int fibonacci(int n) {
  if (n <= 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}

int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

// Тестування
void testBasicFunctions() {
  print('Sum: ${calculateSum(7, 5)}');
  print('Average: ${calculateAverage([4.5, 3.0, 5.5])}');
}

void testAdvancedFunctions() {
  print(formatName('Oscar', 'Petrenko'));
  print(formatName('Oscar', 'Petrenko', middleName: 'Ivanovych'));
  print(formatName('Oscar', 'Petrenko', uppercase: true));
  print(formatName('Oscar', 'Petrenko', middleName: 'Ivanovych', uppercase: true));

  print('Fibonacci(6): ${fibonacci(6)}');
  print('Factorial(5): ${factorial(5)}');
}

void demonstrateFunctions() {
  testBasicFunctions();
  testAdvancedFunctions();
  testFunctionalProgramming();
}