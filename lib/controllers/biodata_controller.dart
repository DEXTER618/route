import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BiodataController extends GetxController {
  final Map<String, dynamic> data = Get.arguments ?? {'nama': '-', 'umur': '-', 'alamat': '-'};

  void showSnackbar() {
    Get.snackbar('Notifikasi', 'Nama: ${data['nama']}, Umur: ${data['umur']}');
  }

  void showBottomSheet() {
    Get.bottomSheet(
      Container(
        color: Colors.white,
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Opsi Lain', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('Menu Pilihan 1'),
              onTap: () => Get.back(),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Menu Pilihan 2'),
              onTap: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }

  void showDeleteDialog() {
    Get.defaultDialog(
      title: 'Hapus Data',
      middleText: 'Apakah Anda yakin ingin menghapus data ini?',
      textConfirm: 'Ya',
      textCancel: 'Tidak',
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back();
        Get.snackbar('Berhasil', 'Data berhasil dihapus');
      },
      onCancel: () {
        Get.back();
      },
    );
  }

  void goBack() {
    Get.back();
  }
}
