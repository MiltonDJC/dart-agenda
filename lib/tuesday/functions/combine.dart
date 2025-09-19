void combine(List<String> names, List<int> ages) {
  // Map<String, int> combinedList = {};
  // for (var i = 0; i < names.length; i++) {
  //   var person = {names[i]: ages[i]};
  //   combinedList.addAll(person);
  // }
  final combinedList = Map.fromIterables(names, ages);
  for (var person in combinedList.entries) {
    print("${person.key}: ${person.value}");
  }
}
