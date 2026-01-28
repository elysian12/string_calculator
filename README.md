# String Calculator — TDD Kata (Dart)

This repo implements the classic **String Calculator** kata using **Test-Driven Development (TDD)**.

## Problem statement
Implement `add(String numbers) -> int` in `lib/string_calculator.dart`.

### Rules (built incrementally via TDD)
- **Empty string** returns `0`
  - `add("") == 0`
- **Single number** returns that number
  - `add("1") == 1`
- **Two numbers** (comma-separated) returns their sum
  - `add("1,2") == 3`
- **N numbers** returns their sum
  - `add("1,2,3,4,5") == 15`
- **Newlines are valid separators** (treated like commas)
  - `add("1\n2,3") == 6`
- **Custom delimiter** support using the header format `//<delim>\n`
  - `add("//;\n1;2") == 3`
- **Negatives are not allowed**
  - `add("1,-2")` throws an exception
  - When multiple negatives exist, the exception message includes **all** negatives (e.g. `-2,-3`)

All of the above behavior is specified in `test/string_calculator_test.dart`.

## Test conventions
Tests use **Given / When / Then** phrasing in the test name, and follow **AAA (Arrange, Act, Assert)** inside the body to keep intent and structure consistent.

## TDD workflow (how this was built)
Each rule was added in a small Red → Green → Refactor loop:
- **Red**: write the next failing test case
- **Green**: implement the smallest change to make it pass
- **Refactor**: clean up while keeping tests green

The test progression mirrors the kata steps:
1. Empty input
2. Single number
3. Two numbers
4. N numbers
5. Newline delimiter support
6. Custom delimiter header (`//;\n`)
7. Negative number validation (+ show all negatives in the error message)

## Run tests
From the project root:

```bash
flutter test
```

## Usage
The core API is:

```dart
import 'package:string_calculator/string_calculator.dart';

void main() {
  print(add("1,2,3")); // 6
  print(add("//;\n1;2")); // 3
}
```