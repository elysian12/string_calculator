int add(String numbers) {
  if (numbers.isEmpty) {
    return 0;
  }
  if (numbers.length == 1) {
    return int.parse(numbers);
  }
  final sanitized = numbers.replaceAll('\n', ',');
  final parts = sanitized.split(',');
  final sum = parts.map(int.parse).reduce((a, b) => a + b);
  return sum;
}
