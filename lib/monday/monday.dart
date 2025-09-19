final List<String> hobbies = ["Programming", "Play games", "Play the guitar"];
final Map<String, int> friendsAge = {
  "FriendOne": 22,
  "FriendTwo": 24,
  "FriendThree": 26,
};
String? userName = "Milton"; /* Ejercicio 1 */
void showHobbies(List<String> listOfHobbies) {
  for (var hobby in listOfHobbies) {
    print(hobby);
  }
} /* Ejercicio 2 */

void showFriendsAge(Map<String, int> mapOfFriendsAge) {
  for (var friend in mapOfFriendsAge.entries) {
    print("The age of ${friend.key} is ${friend.value}.");
  }
} /* Ejercicio 3 */

void showWelcomeToUser() {
  print("Welcome ${userName ?? "Unknown user"}.");
}

void main() {
  showHobbies(hobbies);
  showFriendsAge(friendsAge);
  showWelcomeToUser();
}
