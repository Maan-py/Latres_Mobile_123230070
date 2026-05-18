import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugas_film/controllers/auth_controller.dart';
import 'package:tugas_film/controllers/home_controller.dart';
import 'package:tugas_film/views/detail_view.dart';
import 'package:tugas_film/views/favorite_view.dart';
import 'package:tugas_film/views/login_view.dart';
import 'package:tugas_film/views/main_wrapper.dart';
import 'package:tugas_film/views/profile_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(AuthController(), permanent: true);
  Get.put(HomeController(), permanent: true);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find();

    return GetMaterialApp(
      title: 'Tugas Film',
      home: LoginView(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      initialRoute: authController.isLoggedIn.value ? "/home" : "/login",
      getPages: [
        GetPage(name: "/login", page: () => LoginView()),
        GetPage(name: "/home", page: () => MainWrapper()),
        GetPage(name: "/favorite", page: () => FavoriteView()),
        GetPage(name: "/profile", page: () => ProfileView()),
        GetPage(name: "/detail", page: () => DetailView()),
      ],
    );
  }
}
