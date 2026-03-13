# Dart Fundamentals Assignment

**Name:** Yared  
**Student ID:** ATE/3699/15
**Course:** Mobile Application Development  
**Assignment:** Dart Fundamentals — Lists, Functions, OOP, and Async Programming

---

## Overview

This repository contains two Dart programs that demonstrate core Dart language
features required for Flutter mobile development.

### Task 1 — Number Analysis App (`task1/number_analysis.dart`)

A command-line program that performs statistical analysis on a list of integers.
It implements `findMax`, `findMin`, `calculateSum`, and `calculateAverage`
functions using manual loops (no built-in collection methods). The program also
includes bonus features: empty-list guards, a `countNegatives` function, a
manual bubble-sort implementation, and a side-by-side comparison using Dart's
built-in collection methods (`reduce`, `fold`, `where`).

### Task 2 — Async Calculator App (`task2/calculator_app.dart`)

An object-oriented calculator built around a `Calculator` class. It demonstrates
class design, exception handling (`ArgumentError` for division by zero), and
asynchronous programming with `Future`, `async`, and `await`. Bonus extensions
include a calculation history log, chained operations across a list of values, a
custom `InvalidOperationException` class, and parallel execution using
`Future.wait()` with timing comparison.

---

## How to Run

```bash
# Task 1
dart run task1/number_analysis.dart

# Task 2
dart run task2/calculator_app.dart
```

Or paste the code into [DartPad](https://dartpad.dev) and press **Run**.

---

## Repository Structure

```
dart-fundamentals-assignment/
├── task1/
│   └── number_analysis.dart   # Task 1 source code + Q1–Q5
├── task2/
│   └── calculator_app.dart    # Task 2 source code + Q6–Q10
├── reflection.md              # Reflection questions QR1–QR4
└── README.md                  # This file
```
