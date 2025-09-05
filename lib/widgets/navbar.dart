import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';

class BottomNavbar extends StatefulWidget {
  final int selectedItem;
  const BottomNavbar({super.key, required this.selectedItem});

  @override
  State<BottomNavbar> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNavbar> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.selectedItem;
  }

  void changeSelectedNavBar(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/beranda');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/chat');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/eco-detect');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/jual');
        break;
      case 4:
        Navigator.pushReplacementNamed(context, '/profil');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;
    return Container(
      height: sizeheight * 80 / fullheight,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: grey,
            spreadRadius: 0,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Bottom Navigation Bar
          Positioned.fill(
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              showUnselectedLabels: true,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_filled, size: 26),
                  label: 'Beranda',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.chat_outlined, size: 26),
                  label: 'Chat',
                ),
                BottomNavigationBarItem(icon: SizedBox.shrink(), label: ''),
                BottomNavigationBarItem(
                  icon: Icon(Icons.sell_outlined, size: 26),
                  label: 'Jual',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person, size: 26),
                  label: 'Profil',
                ),
              ],
              selectedItemColor: medStudeal,
              unselectedItemColor: grey,
              currentIndex: _currentIndex,
              onTap: changeSelectedNavBar,
            ),
          ),

          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/eco-detect');
              },
              child: Column(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: medStudeal,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Image.asset('assets/images/scan.png', width: 30),
                  ),
                  SizedBox(height: sizeheight * 10 / fullheight),
                  Text(
                    'Eco-Detect',
                    style: TextStyle(
                      color: grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
