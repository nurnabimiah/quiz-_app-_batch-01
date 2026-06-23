

import 'package:shared_preferences/shared_preferences.dart';

class SharePreService{

 static Future<void> saveTheme(bool isDark) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isDarkTheme", isDark);
  }

  static Future<bool> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isDarkTheme") ?? false;
  }


 static Future<void> saveToken(String token) async {
   final prefs = await SharedPreferences.getInstance();
   await prefs.setString("auth_token", token);
 }


 static Future<String?> getToken() async {
   final prefs = await SharedPreferences.getInstance();
   return prefs.getString("auth_token");
 }

 static Future<void> saveRole(String role) async {
   final prefs = await SharedPreferences.getInstance();
   await prefs.setString("user_role", role);
 }

 static Future<String?> getRole() async {
   final prefs = await SharedPreferences.getInstance();
   return prefs.getString("user_role");
 }

  static Future<void> clearAuthData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("auth_token");
    await prefs.remove("user_role");
  }

}

