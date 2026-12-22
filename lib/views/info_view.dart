import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Info'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Halaman ini menggantikan halaman Tentang Aplikasi lewat Get.off(), sehingga tidak ada lagi di riwayat halaman.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Get.offAllNamed('/beranda');
                },
                child: Text('Ke beranda dari awal (Get.offAll)'),
              ),
              SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Get.back();
                },
                child: Text('Kembali (Get.back)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
