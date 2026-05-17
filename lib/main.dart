import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:tugas_film/views/login_view.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: LoginView(), debugShowCheckedModeBanner: false);
  }
}
