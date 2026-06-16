import 'package:flutter/material.dart';

class MenuIconPage extends StatelessWidget {
  const MenuIconPage({super.key});

  @override
  Widget build(BuildContext context) {

    final menus = [
      {"judul": "Menu 1", "gambar": "assets/images/gambar1.png"},
      {"judul": "Menu 2", "gambar": "assets/images/gambar2.png"},
      {"judul": "Menu 3", "gambar": "assets/images/gambar3.png"},
    ];


    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu Icon Aplikasi"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: menus.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${menus[index]['judul']} dipilih"),
                  ),
                );
              },

              child: Card(
                elevation: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      menus[index]['gambar']!,
                      width: 50,
                      height: 50,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      menus[index]['judul']!,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
