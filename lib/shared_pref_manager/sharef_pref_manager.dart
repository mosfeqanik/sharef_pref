import 'package:shared_preferences/shared_preferences.dart';


Future<void> saveUserData()async {
  print("saveFunction is called");
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString("username",'Mehedi');
  await prefs.setInt("age",24);
}

Future<void> readUserData()async {
  final prefs = await SharedPreferences.getInstance();
  var userName = prefs.getString("username");
  print(userName);
  var userAge = await prefs.getInt("age");
  print(userAge);
}