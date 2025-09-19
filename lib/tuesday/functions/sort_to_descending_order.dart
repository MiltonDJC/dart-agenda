void sortToDescendingOrder(List<int> numeros) {
  final listToBeOrdered = [...numeros];
  listToBeOrdered.sort((a, b) => b.compareTo(a));
  for (var number in listToBeOrdered) {
    print(number);
  }
}
