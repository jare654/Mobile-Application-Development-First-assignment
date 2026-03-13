// Task 2: Async Calculator App
// Name: Yared
// Description: A Dart program demonstrating OOP, exception handling, and
//              asynchronous programming through an arithmetic Calculator class.

import 'dart:async';

// 
// BONUS: Custom Exception Class
// 

/// A custom exception thrown when an unrecognized operation string is passed
/// to computeAsync(). Extending Exception (rather than using a generic error)
/// makes it easy for callers to catch this specific problem.
class InvalidOperationException implements Exception {
  final String operation;
  final String message;

  InvalidOperationException(this.operation)
      : message = 'Invalid operation: "$operation". '
            'Supported operations are: add, subtract, multiply, divide.';

  @override
  String toString() => 'InvalidOperationException: $message';
}

// 
// CALCULATOR CLASS
// 

/// A calculator that performs basic arithmetic operations.
/// Supports both synchronous and asynchronous (simulated-delay) modes,
/// and maintains a history log of every completed calculation.
class Calculator {
  /// Human-readable name for this calculator instance.
  final String name;

  /// BONUS: History log — stores a record of every completed calculation.
  final List<String> _history = <String>[];

  /// Named constant for the simulated network delay (avoids magic numbers).
  static const Duration _simulatedDelay =
      Duration(seconds: 1, milliseconds: 500);

  /// Constructs a Calculator with the given [name].
  Calculator(this.name);

  // --------------------------------------------------------------------------
  // Synchronous arithmetic methods
  // --------------------------------------------------------------------------

  /// Returns the sum of [a] and [b].
  double add(double a, double b) => a + b;

  /// Returns the difference of [a] minus [b].
  double subtract(double a, double b) => a - b;

  /// Returns the product of [a] and [b].
  double multiply(double a, double b) => a * b;

  /// Returns the quotient of [a] divided by [b].
  /// Throws an [ArgumentError] with a descriptive message if [b] is zero,
  /// because division by zero is mathematically undefined. Throwing lets the
  /// caller decide how to handle the error (log it, show a dialog, etc.).
  double divide(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Cannot divide by zero.');
    }
    return a / b;
  }

  // --------------------------------------------------------------------------
  // Asynchronous methods
  // --------------------------------------------------------------------------

  /// Performs the named [op] on [a] and [b] after a simulated network delay.
  ///
  /// Uses a switch statement to dispatch to the correct synchronous method.
  /// The 1.5-second delay simulates a real-world scenario such as fetching
  /// a result from a remote server.
  ///
  /// Throws [InvalidOperationException] if [op] is not recognized.
  Future<double> computeAsync(double a, double b, String op) async {
    double result;

    switch (op) {
      case 'add':
        result = add(a, b);
        break;
      case 'subtract':
        result = subtract(a, b);
        break;
      case 'multiply':
        result = multiply(a, b);
        break;
      case 'divide':
        result = divide(a, b);
        break;
      default:
        // BONUS: Throw a custom exception for unrecognized operations.
        throw InvalidOperationException(op);
    }

    // Simulate network / server processing time.
    await Future.delayed(_simulatedDelay);
    return result;
  }

  /// Calls [computeAsync], prints a formatted result, and records it in the
  /// history log. Any error (division by zero, invalid operation, etc.) is
  /// caught and printed as a user-friendly message so the program never crashes.
  Future<void> displayResult(double a, double b, String op) async {
    try {
      final double result = await computeAsync(a, b, op);
      final String output = '$op($a, $b) = $result';
      print(output);
      _history.add(output); // BONUS: record successful calculations.
    } on ArgumentError catch (e) {
      final String errorMsg = 'Error: ${e.message}';
      print(errorMsg);
      _history.add('$op($a, $b) -> ERROR: ${e.message}');
    } on InvalidOperationException catch (e) {
      final String errorMsg = 'Error: ${e.message}';
      print(errorMsg);
      _history.add('$op($a, $b) -> ERROR: ${e.message}');
    } catch (e) {
      print('Unexpected error: $e');
      _history.add('$op($a, $b) -> UNEXPECTED ERROR: $e');
    }
  }

  // 
  // BONUS: Chain operations
  //

  /// Applies [op] sequentially across all [values], left to right.
  /// For example, computeChained([1, 2, 3, 4], 'add') computes
  /// ((1 + 2) + 3) + 4 = 10.
  ///
  /// The method is async to match the assignment's async theme — it awaits
  /// the simulated delay once after computing the final result.
  Future<double> computeChained(List<double> values, String op) async {
    if (values.isEmpty) {
      throw ArgumentError('Cannot chain operations on an empty list.');
    }

    double accumulator = values[0];
    for (int i = 1; i < values.length; i++) {
      // Dispatch to the appropriate synchronous method.
      switch (op) {
        case 'add':
          accumulator = add(accumulator, values[i]);
          break;
        case 'subtract':
          accumulator = subtract(accumulator, values[i]);
          break;
        case 'multiply':
          accumulator = multiply(accumulator, values[i]);
          break;
        case 'divide':
          accumulator = divide(accumulator, values[i]);
          break;
        default:
          throw InvalidOperationException(op);
      }
    }

    await Future.delayed(_simulatedDelay);
    return accumulator;
  }

  // 
  // BONUS: History log
  // 

  /// Prints every calculation this calculator has performed so far.
  void printHistory() {
    print('');
    print('--- Calculation History for $name ---');
    if (_history.isEmpty) {
      print('  (no calculations yet)');
    } else {
      for (int i = 0; i < _history.length; i++) {
        print('  ${i + 1}. ${_history[i]}');
      }
    }
    print('--- End of History ---');
  }
}

// 
// MAIN
// 

Future<void> main() async {
  final Calculator calc = Calculator('MyCalculator');
  print('--- ${calc.name} ---');
  print('');

  //  Sequential operations (one-by-one, with 1.5 s delay each) 
  print('Sequential Operations');
  print('======================');
  await calc.displayResult(10, 4, 'add');
  await calc.displayResult(10, 4, 'subtract');
  await calc.displayResult(10, 4, 'multiply');
  await calc.displayResult(10, 4, 'divide');
  await calc.displayResult(15, 3, 'divide');
  await calc.displayResult(10, 0, 'divide'); // Divide-by-zero error test

  // BONUS: Test custom exception for an invalid operation.
  await calc.displayResult(5, 3, 'modulo'); // Unknown operation
  print('');

  // BONUS: Chain operations 
  print('Chained Operations');
  print('===================');
  try {
    final List<double> chainValues = <double>[1, 2, 3, 4, 5];
    final double chainSum = await calc.computeChained(chainValues, 'add');
    print('Chained add($chainValues) = $chainSum');

    final double chainProduct =
        await calc.computeChained(chainValues, 'multiply');
    print('Chained multiply($chainValues) = $chainProduct');
  } catch (e) {
    print('Chain error: $e');
  }
  print('');

  //  BONUS: Parallel futures 
  // Run multiple independent calculations at the same time using Future.wait().
  // Because each call's 1.5 s delay overlaps, all four complete in ~1.5 s
  // total rather than ~6 s if done sequentially.
  print('Parallel Operations (via Future.wait)');
  print('======================================');

  final Stopwatch stopwatch = Stopwatch()..start();

  // Launch all four futures concurrently — none blocks the others.
  final List<double> parallelResults = await Future.wait(<Future<double>>[
    calc.computeAsync(100, 50, 'add'),
    calc.computeAsync(100, 50, 'subtract'),
    calc.computeAsync(100, 50, 'multiply'),
    calc.computeAsync(100, 50, 'divide'),
  ]);

  stopwatch.stop();

  print('add(100, 50)      = ${parallelResults[0]}');
  print('subtract(100, 50) = ${parallelResults[1]}');
  print('multiply(100, 50) = ${parallelResults[2]}');
  print('divide(100, 50)   = ${parallelResults[3]}');
  print('⏱  Parallel batch completed in '
      '${stopwatch.elapsedMilliseconds} ms '
      '(≈1.5 s instead of ≈6 s sequentially).');
  // Explanation: Future.wait() starts all futures at the same time. Since the
  // delay inside each future is independent (think: four network requests sent
  // simultaneously), they overlap, and the total wall-clock time is roughly
  // equal to the single longest future — about 1.5 seconds.
  print('');

  // BONUS: Print history 
  calc.printHistory();

  print('');
  print('All calculations complete.');
}

// 
// CONCEPTUAL QUESTIONS (Q6 – Q10)
// 

/*
Q6. What is the difference between a synchronous function and an asynchronous
    function in Dart? In your Calculator class, why is divide() synchronous
    while computeAsync() is asynchronous?

    A synchronous function executes its body from top to bottom and blocks
    the caller until it returns a result.  An asynchronous function (marked
    `async`) returns a Future immediately and may suspend execution at any
    `await` point, allowing other code to run in the meantime.

    divide() is synchronous because the actual arithmetic (a / b) is
    instantaneous — there is nothing to wait for.  computeAsync() is
    asynchronous because it simulates a time-consuming operation (like a
    network request) using Future.delayed().  Marking it `async` lets the
    program await the delay without freezing.

------------------------------------------------------------------------

Q7. Explain the purpose of the await keyword in Dart. What happens if you
    forget to use await when calling an async function that returns a Future?
    What does your program print instead of the result?

    `await` pauses the current async function until the Future it is
    awaiting completes, then unwraps the Future to give you the actual
    value.

    If you forget `await`, the expression evaluates to a Future object
    instead of the resolved value.  For example, printing without await
    would output something like "Instance of 'Future<double>'" rather
    than the numeric result.  Additionally, subsequent code that depends
    on the result would execute before the async operation finishes,
    causing incorrect ordering or logic errors.

------------------------------------------------------------------------

Q8. What is the purpose of the try-catch block in your displayResult()
    method? What would happen if you removed it and called
    displayResult(10, 0, 'divide')?

    The try-catch block allows the program to intercept exceptions thrown
    during computation (e.g., ArgumentError from divide-by-zero) and handle
    them gracefully — in this case, by printing a user-friendly error
    message instead of crashing.

    Without try-catch, calling displayResult(10, 0, 'divide') would
    propagate the ArgumentError upward.  Since main() also lacks a
    try-catch around that call, the Dart runtime would terminate the program
    with an unhandled exception stack trace — a poor user experience that
    also prevents any subsequent operations from running.

------------------------------------------------------------------------

Q9. Why is it good design to have divide() throw an ArgumentError rather
    than simply returning 0 or printing an error inside the divide() method
    itself? What principle of function design does this reflect?

    Throwing an error follows the Separation of Concerns principle: the
    divide() method is responsible only for performing division. Deciding
    *how* to present or recover from an error is the caller's
    responsibility, not divide()'s.

    Returning 0 silently hides a bug — the caller has no way to tell
    whether the result "0" was a legitimate quotient (e.g., 0 / 5) or an
    error indicator. Printing inside divide() couples the computation to
    a specific output channel, making the method impossible to reuse in
    a GUI, logging framework, or any non-console context.

    By throwing, divide() forces the caller to handle the error explicitly,
    which makes bugs visible and the code more flexible.

------------------------------------------------------------------------

Q10. What does the async keyword on main() allow you to do? Could this
     assignment have been written without making main() async?

     Marking main() as `async` lets us use `await` inside it, which is
     necessary because we need to wait for each displayResult() call to
     finish before starting the next one (to observe the delays in order).

     Technically, Dart allows returning a Future from main() even without
     the `async` keyword — you could chain futures with `.then()` and
     `.catchError()` callbacks.  However, the resulting code would be far
     harder to read and reason about (known as "callback hell").  The
     async/await syntax is syntactic sugar that makes asynchronous code
     look and behave almost like synchronous code, which is a major
     readability win.
*/
