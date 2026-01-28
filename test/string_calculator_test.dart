import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator/string_calculator.dart';

// Unit Test Convention :
// Given :
// When :
// Then :

void main() {
  test(
      'Given an empty string, when the add function is called, then it should return 0',
      () {
    // Arrange
    const numbers = '';
    // Act
    final result = add(numbers);
    // Assert
    expect(result, 0);
  });

  test(
      'Given a single number, when the add function is called, then it should return the number',
      () {
    // Arrange
    const numbers = '1';
    // Act
    final result = add(numbers);
    // Assert
    expect(result, 1);
  });
}
