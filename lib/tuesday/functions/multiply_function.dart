void multiplyFunction(List<int> numeros) {
  final numbersMultiplied = numeros.map((number) => number * 2).toList();

  for (var numberMultiplied in numbersMultiplied) {
    print(numberMultiplied);
  }
}
