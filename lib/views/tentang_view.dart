import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TentangView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tentang aplikasi'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Aplikasi Biodata dibuat untuk belajar route management pada GetX: berpindah halaman, mengirim data, serta menampilkan snackbar, bottom sheet, dan dialog.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Get.offNamed('/info');
                },
                child: Text('Halaman info (Get.off)'),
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
