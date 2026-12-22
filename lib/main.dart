import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/splash_view.dart';
import 'views/login_view.dart';
import 'views/beranda_view.dart';
import 'views/tentang_view.dart';
import 'views/info_view.dart';
import 'views/biodata_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Aplikasi Biodata',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => SplashView()),
        GetPage(name: '/login', page: () => LoginView()),
        GetPage(name: '/beranda', page: () => BerandaView()),
        GetPage(name: '/tentang', page: () => TentangView()),
        GetPage(name: '/info', page: () => InfoView()),
        GetPage(name: '/biodata', page: () => BiodataView()),
      ],
    );
  }
}
