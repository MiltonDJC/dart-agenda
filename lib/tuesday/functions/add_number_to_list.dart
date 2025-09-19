void addNumberToList(List<int> numeros, int numberToAdd) {
  numeros.add(numberToAdd);
  for (var number in numeros) {
    print(number);
  }
}
