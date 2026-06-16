import 'package:flutter/material.dart';

void main(){
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavigasiBawah(),
    ),

  );
}


class NavigasiBawah extends StatefulWidget {
  const NavigasiBawah({super.key});

  @override
  State<NavigasiBawah> createState() => _NavigasiBawahState();
}

class _NavigasiBawahState extends State<NavigasiBawah> {

  int _index = 0;
  final List<Widget>_pages = const [
    HomeTab(),
    ProductTab(),
    ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) {
          setState(() {
            _index = i;
          });
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag),
              label: "Product"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.verified_user),
              label: "Profile"
          ),
        ],
      ),
    );
  }
}



class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "ini halaman home ",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}



class ProductTab extends StatelessWidget {
  const ProductTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Ini halaman Produk",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}


class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "anda berada dihalaman profile",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}











