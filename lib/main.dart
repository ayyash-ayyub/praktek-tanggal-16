import 'package:flutter/material.dart';
import 'package:tanggal16juni/screens/list_product.dart';
import 'package:tanggal16juni/screens/menu_icon.dart';
import 'package:tanggal16juni/screens/navigasi_bawah.dart';
import 'package:tanggal16juni/screens/navigasi_samping.dart';

void main(){
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
     // home:NavigasiBawah(),
      home: ListProduct(),
    );
  }
}

