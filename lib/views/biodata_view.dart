import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/biodata_controller.dart';

class BiodataView extends StatelessWidget {
  final BiodataController q = Get.put(BiodataController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Biodata'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Nama: ${q.data['nama']}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Umur: ${q.data['umur']}', style: TextStyle(fontSize: 16)),
              SizedBox(height: 8),
              Text('Alamat: ${q.data['alamat']}', style: TextStyle(fontSize: 16)),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => q.showSnackbar(),
                child: Text('Notifikasi (Snackbar)'),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => q.showBottomSheet(),
                child: Text('Opsi lain (Bottom sheet)'),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () => q.showDeleteDialog(),
                child: Text('Hapus data (Dialog)', style: TextStyle(color: Colors.white)),
              ),
              SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => q.goBack(),
                child: Text('Kembali (Get.back)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
