import 'task1_variables.dart';
import 'task2_functions.dart';
import 'task3_classes.dart';
import 'task4_collections.dart';
import 'task5_async.dart';

void main() async {
  print('=== Dart Coursework Launcher ===');

  // Task 1: Variables
  demonstrateVariables();

  // Task 2: Functions
  demonstrateFunctions();

  // Task 3: Classes & University System
  runUniversityDemo();

  // Task 4: Collections
  demonstrateLists();
  demonstrateSets();
  demonstrateMaps();
  demonstrateAdvancedOperations();

  // Task 5: Async
  await demonstrateFutures();
  await demonstrateStreams();
  await demonstrateFileOperations();
}