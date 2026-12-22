import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final s = TextEditingController();
  final p = TextEditingController();

  void login() {
    if (s.text == 'admin' && p.text == '1234') {
      Get.offNamed('/beranda');
    } else {
      Get.snackbar('Error', 'Username atau Password salah (admin/1234)');
    }
  }
}
