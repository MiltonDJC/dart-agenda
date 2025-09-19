void filterFunction(List<int> numeros) {
  final numbersHigherThanThree = numeros.where((number) => number > 3).toList();
  for (var number in numbersHigherThanThree) {
    print(number);
  }
}
