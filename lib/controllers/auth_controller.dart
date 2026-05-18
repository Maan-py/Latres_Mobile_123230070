import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  RxBool isLoggedIn = false.obs;
  RxString username = "".obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool("isLogin") ?? false;
    username.value = prefs.getString("username") ?? "";
  }

  void login(String user, String password) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString("user_$user");

    if ((stored != null && stored == password) ||
        (user == "maan" && password == "maan")) {
      await prefs.setBool("isLogin", true);
      await prefs.setString("username", user);

      isLoggedIn.value = true;
      username.value = user;

      Get.offAllNamed("/home");
    } else {
      Get.snackbar(
        "Login Gagal!",
        "Username atau password salah",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
    }
  }

  void register(String user, String password, String confirmPassword) async {
    if (user.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Register Gagal!",
        "Username dan password harus diisi",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar(
        "Register Gagal!",
        "Password dan konfirmasi tidak sama",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    final key = "user_$user";
    if (prefs.getString(key) != null) {
      Get.snackbar(
        "Register Gagal!",
        "Username sudah terdaftar",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
      return;
    }

    await prefs.setString(key, password);
    await prefs.setBool("isLogin", true);
    await prefs.setString("username", user);

    isLoggedIn.value = true;
    username.value = user;

    Get.offAllNamed('/home');
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    isLoggedIn.value = false;
    username.value = "";
    Get.offAllNamed("/login");
  }
}
