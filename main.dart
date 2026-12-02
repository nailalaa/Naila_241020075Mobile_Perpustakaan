import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'view/buku_view.dart';
import 'view/mahasiswa_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistem Perpustakaan', 
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('SIPUS - Mahasiswa & Buku'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Mahasiswa'),
                Tab(text: 'Buku'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              MahasiswaView(),
              BukuView(),
            ],
          ),
        ),
      ),
    );
  }
}