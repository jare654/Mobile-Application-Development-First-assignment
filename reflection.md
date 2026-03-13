
# Reflection — Dart Fundamentals Assignment
**Name:** Yared  
**Student ID:** ATE/3699/15
**Course:** Mobile Application Development  
**Assignment:** Dart Fundamentals — Lists, Functions, OOP, and Async Programming


## QR1. Which concept was hardest to understand?

The concept I found most challenging was **async/await and Futures**. When I first
encountered `Future<double>`, I struggled to understand why a function that
"returns a double" was actually returning a `Future<double>` — the idea that the
real value lives *inside* the Future, wrapped like a package that hasn't arrived
yet, was unintuitive.

My specific moment of confusion came when I accidentally omitted `await` before
a call to `computeAsync()`. Instead of seeing a number, the console printed
`Instance of 'Future<double>'`. At first I thought my function was broken; then
I realised that without `await`, Dart simply hands you the unopened Future. Once
I mentally reframed `await` as "open the package and give me what's inside," the
concept clicked. The analogy of ordering food (you get a receipt/Future right
away, but the actual meal arrives later) also helped solidify my understanding.

## QR2. Changing List\<int\> to List\<double\>

If I needed to switch my Task 1 code from `List<int>` to `List<double>`, I would
need to change the following:

1. **The type declaration** of the list variable in `main()`.
2. **Every function signature** — parameter types (`List<int>` → `List<double>`)
   and return types (`int` → `double` for `findMax`, `findMin`, `calculateSum`).
3. **Local variables** inside each function that store intermediate values (e.g.,
   `int max` → `double max`, `int sum` → `double sum`).
4. **The accumulator initial value** in `calculateSum` (from `0` to `0.0`).

That is roughly **8–10 individual edits spread across 5 functions plus main()**.
This exercise highlights why thinking about data types early matters — a design
that anticipates possible type changes (for example, using generics or `num`
instead of `int`) reduces the cost of future modifications. In production Dart
code, using `num` as a common supertype could have made the functions work for
both integers and doubles without any changes at all.

## QR3. Real-world async operation in Flutter

A concrete example is a **weather app** that fetches forecast data from a REST API.
The app would call `http.get(Uri.parse('https://api.weather.com/forecast'))`,
which returns a `Future<http.Response>`. The Future resolves to the HTTP response
containing JSON data once the server replies.

While the user waits, the UI should remain interactive — Flutter's async model
ensures the event loop keeps processing touch events and animations. Best practice
is to show a `CircularProgressIndicator` (loading spinner) while awaiting the
Future, then replace it with the forecast widget once data arrives. If the request
fails (e.g., no internet), the catch block would display a friendly "No connection"
message instead of crashing the app.

## QR4. One big function vs. separate add / subtract / multiply / divide methods

If a colleague asked me this, I would say **both approaches have merit**, but
separate methods are preferable for several reasons:

**Advantages of separate methods:**
- **Single Responsibility:** each method does exactly one thing, making it easy to
  test, read, and debug independently.
- **Type safety:** the compiler can verify each method individually.
- **Error isolation:** `divide()` needs special error handling (division by zero)
  that the other three do not; putting everything in one function would force all
  operations to share error-handling logic that most of them don't need.
- **Extensibility:** adding a new operation (e.g., `power()`) is just adding a new
  method; there is no risk of breaking existing ones.

**Advantages of a single parameterised function:**
- **Less boilerplate** when many operations share the exact same structure.
- **Easier dynamic dispatch** — the caller can pass an operation name from user
  input without needing a separate mapping layer.

In practice, my code uses **both patterns**: the individual methods provide clean,
testable units of logic, and `computeAsync()` acts as the single dispatching
function that the caller interacts with. This layered design gives the best of
both worlds.
