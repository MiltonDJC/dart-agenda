int totalSum(List<int> numeros) {
  // int totalSum = 0;
  // for (var num in numeros) {
  //   totalSum += num;
  // }
  // return totalSum;
  return numeros.reduce((a, b) => a + b);
}
