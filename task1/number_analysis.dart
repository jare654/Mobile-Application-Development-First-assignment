// Task 1: Number Analysis App
// Name: Yared
// Description: A Dart program that performs comprehensive analysis on a list
//              of integers, demonstrating lists, functions, loops, and control flow.

// 
// CORE FUNCTIONS (Manual Loop Implementations)
// 

/// Returns the largest number in [numbers] using a manual loop.
/// Initializes the running maximum to the first element so that it works
/// correctly even when every element is negative.
int findMax(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('Cannot find maximum of an empty list.');
  }

  int max = numbers[0]; // Start with the first element, not 0 or a magic number.
  for (final int number in numbers) {
    if (number > max) {
      max = number;
    }
  }
  return max;
}

/// Returns the smallest number in [numbers] using a manual loop.
/// Uses the same "first-element initialization" strategy as findMax().
int findMin(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('Cannot find minimum of an empty list.');
  }

  int min = numbers[0];
  for (final int number in numbers) {
    if (number < min) {
      min = number;
    }
  }
  return min;
}

/// Returns the sum of all values in [numbers] using an accumulator pattern.
/// The accumulator starts at 0 and each element is added in turn.
int calculateSum(List<int> numbers) {
  int sum = 0; // Accumulator
  for (final int number in numbers) {
    sum += number;
  }
  return sum;
}

/// Returns the arithmetic mean of [numbers] as a double.
/// Delegates to calculateSum() to avoid duplicating summation logic —
/// this follows the DRY (Don't Repeat Yourself) principle.
double calculateAverage(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('Cannot compute average of an empty list.');
  }

  final int sum = calculateSum(numbers);
  return sum / numbers.length; // Integer division would lose the decimal part.
}

// ============================================================================
// BONUS FUNCTIONS
// ============================================================================

/// Returns the count of negative numbers in the list.
/// A negative number is any value strictly less than zero.
int countNegatives(List<int> numbers) {
  int count = 0;
  for (final int number in numbers) {
    if (number < 0) {
      count++;
    }
  }
  return count;
}

/// Returns a new list sorted in ascending order using the Bubble Sort algorithm.
/// Does NOT use the built-in .sort() method — the sorting logic is manual.
/// Bubble sort repeatedly steps through the list, compares adjacent elements,
/// and swaps them if they are in the wrong order until no swaps are needed.
List<int> sortAscending(List<int> numbers) {
  if (numbers.isEmpty) return <int>[];

  // Work on a copy so the original list is not mutated.
  final List<int> sorted = List<int>.from(numbers);
  final int length = sorted.length;

  for (int i = 0; i < length - 1; i++) {
    bool swapped = false; // Optimization: stop early if already sorted.
    for (int j = 0; j < length - 1 - i; j++) {
      if (sorted[j] > sorted[j + 1]) {
        // Swap adjacent elements.
        final int temp = sorted[j];
        sorted[j] = sorted[j + 1];
        sorted[j + 1] = temp;
        swapped = true;
      }
    }
    if (!swapped) break; // No swaps means the list is sorted.
  }
  return sorted;
}

// 
// BONUS: Collection Methods Comparison
//
// Below are alternative implementations using Dart's built-in collection
// methods.  They are more concise but hide the underlying logic.  The manual
// versions above are better for learning; the versions below are preferable
// in production code because they are shorter, well-tested, and expressive.

/// Built-in version of findMax using reduce().
/// reduce() applies a combining function cumulatively to the elements,
/// collapsing the list to a single value.
int findMaxBuiltIn(List<int> numbers) {
  if (numbers.isEmpty) return 0;
  return numbers.reduce((a, b) => a > b ? a : b);
}

/// Built-in version of findMin using reduce().
int findMinBuiltIn(List<int> numbers) {
  if (numbers.isEmpty) return 0;
  return numbers.reduce((a, b) => a < b ? a : b);
}

/// Built-in version of calculateSum using fold().
/// fold() is like reduce() but lets you specify an initial value (here, 0).
int calculateSumBuiltIn(List<int> numbers) {
  return numbers.fold(0, (int sum, int element) => sum + element);
}

/// Built-in version of calculateAverage using fold() for the sum.
double calculateAverageBuiltIn(List<int> numbers) {
  if (numbers.isEmpty) return 0.0;
  return numbers.fold(0, (int sum, int element) => sum + element) /
      numbers.length;
}

/// Built-in version of countNegatives using where().
/// where() filters elements that satisfy a predicate and .length counts them.
int countNegativesBuiltIn(List<int> numbers) {
  return numbers.where((int n) => n < 0).length;
}

// Trade-off summary:
// • Manual loops:   Educational, full control, easy to debug step-by-step.
// • Built-in methods: Concise, declarative, less error-prone, idiomatic Dart.
// In professional projects, prefer built-in methods unless you need custom
// behavior that they cannot express.

// 
// MAIN
// 

void main() {
  // Primary test list — includes positives, negatives, and a variety of values.
  final List<int> numbers = <int>[34, -7, 89, 12, -45, 67, 3, 100, -2, 55];

  // --- Core analysis ---
  final int maxValue = findMax(numbers);
  final int minValue = findMin(numbers);
  final int sumValue = calculateSum(numbers);
  final double avgValue = calculateAverage(numbers);

  // --- Bonus analysis ---
  final int negCount = countNegatives(numbers);
  final List<int> sortedNumbers = sortAscending(numbers);

  // --- Formatted output ---
  print('Number Analysis Results');
  print('========================');
  print('Numbers: $numbers');
  print('Maximum value : $maxValue');
  print('Minimum value : $minValue');
  print('Sum           : $sumValue');
  print('Average       : $avgValue');
  print('Negatives     : $negCount');
  print('Sorted (asc)  : $sortedNumbers');
  print('');

  // --- Built-in methods comparison ---
  print('Built-In Methods Comparison');
  print('============================');
  print('Max (reduce)  : ${findMaxBuiltIn(numbers)}');
  print('Min (reduce)  : ${findMinBuiltIn(numbers)}');
  print('Sum (fold)    : ${calculateSumBuiltIn(numbers)}');
  print('Avg (fold)    : ${calculateAverageBuiltIn(numbers)}');
  print('Negs (where)  : ${countNegativesBuiltIn(numbers)}');
  print('');

  // --- Edge-case tests ---
  print('Edge-Case Tests');
  print('================');

  // All-negative list
  final List<int> allNeg = <int>[-3, -10, -1, -7, -20];
  print('All negatives  : $allNeg');
  print('  Max          : ${findMax(allNeg)}');
  print('  Min          : ${findMin(allNeg)}');
  print('  Sum          : ${calculateSum(allNeg)}');
  print('  Average      : ${calculateAverage(allNeg)}');
  print('');

  // Single element
  final List<int> single = <int>[42];
  print('Single element : $single');
  print('  Max          : ${findMax(single)}');
  print('  Min          : ${findMin(single)}');
  print('  Sum          : ${calculateSum(single)}');
  print('  Average      : ${calculateAverage(single)}');
  print('');

  // Duplicates
  final List<int> dups = <int>[5, 5, 5, 5];
  print('Duplicates     : $dups');
  print('  Max          : ${findMax(dups)}');
  print('  Min          : ${findMin(dups)}');
  print('');

  // Empty list (bonus guard)
  final List<int> empty = <int>[];
  print('Empty list     : $empty');
  printResult('  Max          ', () => findMax(empty));
  printResult('  Min          ', () => findMin(empty));
  printResult('  Sum          ', () => calculateSum(empty));
  printResult('  Average      ', () => calculateAverage(empty));
  printResult('  Negatives    ', () => countNegatives(empty));
  printResult('  Sorted       ', () => sortAscending(empty));
}

// 
// CONCEPTUAL QUESTIONS (Q1 – Q5)
// 

/*
Q1. What is the difference between a List<int> and a List<dynamic> in Dart?
    Why is it usually better to use a typed list like List<int>?

    A List<int> is a homogeneous collection: every element is guaranteed to be
    an integer. A List<dynamic> can hold elements of any type — integers,
    strings, objects, etc. — because `dynamic` disables static type checking
    for those elements.

    Using List<int> is preferable because:
      1. The Dart analyzer can catch type errors at compile time (e.g., trying
         to add a String to a List<int> is flagged immediately).
      2. Code is self-documenting — any reader knows exactly what the list
         contains.
      3. Autocompletion and IDE tooling work better because the element type
         is known.
      4. Runtime type-check overhead is reduced, and certain optimizations
         become possible.

    In contrast, List<dynamic> defers all type checking to runtime, making
    bugs harder to discover and the code harder to maintain.

------------------------------------------------------------------------------------------------------------------------------------------------

Q2. In your findMax() function, why is it important to initialize your
    'running maximum' variable to the first element of the list rather than
    to 0 or to a very small number? What could go wrong?

    Initializing to 0 fails when every element is negative.  For example, if
    the list is [-3, -10, -1], the true maximum is -1, but a loop that starts
    with max = 0 would never update max (because none of the elements exceed
    0) and would incorrectly report 0.

    Initializing to an arbitrary "very small number" (e.g., -999999) is
    fragile: it works only as long as no element is smaller than that sentinel.
    If the list ever contains a value smaller than the chosen sentinel, the
    function silently produces a wrong answer.

    Starting with numbers[0] guarantees correctness for any non-empty list
    because the initial value is already a real element of the list. The loop
    then only needs to check whether any other element is larger.

------------------------------------------------------------------------------------------------------------------------------------------------

Q3. Your calculateAverage() function calls calculateSum() internally. What
    software design principle does this demonstrate, and why is reusing
    existing functions preferable to duplicating code?

    This demonstrates the DRY principle — "Don't Repeat Yourself." By
    calling calculateSum(), the averaging function reuses tested, working
    logic instead of writing the same summation loop a second time.

    Benefits:
      • Single source of truth: if the summation logic needs to change (for
        example, to handle overflow), we change it in one place.
      • Reduced bug surface: duplicated code doubles the chance of a copy-
        paste error.
      • Easier maintenance: future developers only need to understand and
        test one summation implementation.

    This also relates to the Single Responsibility Principle — each function
    does one clearly defined job and delegates sub-tasks to other functions.

------------------------------------------------------------------------------------------------------------------------------------------------

Q4. Describe in plain English what the for-in loop syntax does in Dart. How
    is it different from a traditional for loop with an index? When would you
    prefer one over the other?

    A for-in loop iterates directly over the elements of a collection.  On
    each iteration the loop variable is bound to the next element — you never
    deal with an index variable.  Syntax: `for (final item in list) { … }`.

    A traditional indexed for loop (`for (int i = 0; i < list.length; i++)`)
    explicitly manages a counter and accesses elements via list[i].

    Prefer for-in when:
      • You only need the element values, not their positions.
      • Readability is a priority — for-in is shorter and less error-prone.

    Prefer an indexed for loop when:
      • You need the index (e.g., comparing adjacent elements, building a
        sorted list).
      • You need to modify elements in place via list[i] = newValue.
      • You need to iterate in reverse or skip elements.

------------------------------------------------------------------------------------------------------------------------------------------------

Q5. If someone calls your findMax() function with an empty list, what
    happens? How could you modify the function to handle that case safely?

        Without the empty-list guard, calling numbers[0] on an empty list throws
    a RangeError at runtime because there is no element at index 0.

        In my implementation, the function throws an ArgumentError with a clear
    message when the list is empty. This is safer than silently returning 0
    because 0 could be mistaken for a legitimate maximum.

        The caller can then catch the exception and decide what to do (for example,
    print a friendly warning, log it, or show a UI message). Another safe
    alternative is to return a nullable int (int?) and return null.
*/
  void printResult(String label, Object Function() computation) {
    try {
      final Object result = computation();
      print('$label: $result');
    } on ArgumentError catch (e) {
      print('$label: ${e.message}');
    }
  }
