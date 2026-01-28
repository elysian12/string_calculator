int add(String numbers) {
  if (numbers.isEmpty) {
    return 0;
  }
  if (numbers.length == 1) {
    return int.parse(numbers);
  }

  final numbersList = numbers.split(',');
  final sum = numbersList.map(int.parse).reduce((a, b) => a + b);
  return sum;
}
