import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator/string_calculator.dart';

// Unit Test Convention :
// Given :
// When :
// Then :

void main() {
  group('String Calculator', () {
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

    test(
        'Given two numbers, when the add function is called, then it should return the sum of the numbers',
        () {
      // Arrange
      const numbers = '1,2';
      // Act
      final result = add(numbers);
      // Assert
      expect(result, 3);
    });

    test(
        'Given n numbers, when the add function is called, then it should return the sum of the numbers',
        () {
      // Arrange
      const numbers = '1,2,3,4,5';
      // Act
      final result = add(numbers);
      // Assert
      expect(result, 15);
    });

    test(
        'Given a string with a new line character, when the add function is called, then it should return the sum of the numbers',
        () {
      // Arrange
      const numbers = '1\n2,3';
      // Act
      final result = add(numbers);
      // Assert
      expect(result, 6);
    });

    test(
        'Given a string with a custom delimiter, when the add function is called, then it should return the sum of the numbers',
        () {
      // Arrange
      const numbers = '//;\n1;2';
      // Act
      final result = add(numbers);
      // Assert
      expect(result, 3);
    });

    test(
        'Given a string with a negative number, when the add function is called, then it should throw an exception',
        () {
      // Arrange
      const numbers = '1,-2';

      // Act

      // Assert
      expect(() => add(numbers), throwsException);
    });

    // shows all negative numbers in exception message

    test(
        'Given a string with multiple negative numbers, when the add function is called, then it should throw an exception with all negative numbers',
        () {
      // Arrange
      const numbers = '1,-2,-3';
      // Act
      // Assert
      expect(
        () => add(numbers),
        throwsA(
          predicate(
            (e) => e.toString().contains('-2,-3'),
          ),
        ),
      );
    });
  });
}
