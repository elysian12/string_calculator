int add(String numbers) {
  if (numbers.isEmpty) {
    return 0;
  }
  if (numbers.length == 1) {
    return int.parse(numbers);
  }

  String delimiter = ',';
  String values = numbers;

  if (values.startsWith('//')) {
    delimiter = values[2];
    values = values.substring(4);
  }
  values = values.replaceAll('\n', delimiter);
  final parts = values.split(delimiter);
  final sum = parts.map(int.parse).reduce((a, b) => a + b);
  return sum;
}
