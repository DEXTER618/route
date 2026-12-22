import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BerandaController extends GetxController {
  final n = TextEditingController();
  final u = TextEditingController();
  final al = TextEditingController();

  void goToBiodata() {
    Get.toNamed(
      '/biodata',
      arguments: {
        'nama': n.text,
        'umur': u.text,
        'alamat': al.text,
      },
    );
  }

  void goToTentang() {
    Get.toNamed('/tentang');
  }
}
