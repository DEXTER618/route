import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/beranda_controller.dart';

class BerandaView extends StatelessWidget {
  final BerandaController c = Get.put(BerandaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Beranda'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Isi biodata', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              TextField(
                controller: c.n,
                decoration: InputDecoration(labelText: 'Nama', border: OutlineInputBorder()),
              ),
              SizedBox(height: 12),
              TextField(
                controller: c.u,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Umur', border: OutlineInputBorder()),
              ),
              SizedBox(height: 12),
              TextField(
                controller: c.al,
                decoration: InputDecoration(labelText: 'Alamat', border: OutlineInputBorder()),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => c.goToBiodata(),
                child: Text('Lihat biodata'),
              ),
              SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => c.goToTentang(),
                child: Text('Tentang aplikasi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
