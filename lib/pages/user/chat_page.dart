import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/navbar.dart';
import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: studeal,
        centerTitle: true,
        toolbarHeight: kToolbarHeight,
        automaticallyImplyLeading: false,
        title: const Text(
          'Chat',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: ContainedTabBarView(
          tabs: const [
            Text(
              'Penjual',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)
            ),
            Text(
              'Pembeli',
             style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)
            ),
          ],
          tabBarProperties: TabBarProperties(
            height: 50,
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(
                width: 5,
                color: hijausoft,
              ),
              insets: EdgeInsets.symmetric(horizontal: -50),
            ),
            indicatorWeight: 10, 
            background: Container(
              color: studeal,
            ),
            labelColor: Colors.white,
            unselectedLabelColor: grey,
          ),

          views: const [
            Center(child: Text("Chat Penjual",)),
            Center(child: Text("Chat Pembeli", )),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavbar(selectedItem: 1),
    );
  }
}
