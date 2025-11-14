import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:localizations_test_app/Favorite/favoritescreen.dart';
import 'package:localizations_test_app/Search/search_screen.dart';
import 'package:localizations_test_app/modules/basic.dart';
import 'package:localizations_test_app/ordercart/cart.dart';



class bottom extends StatefulWidget {

   bottom({super.key});

  @override
  State<bottom> createState() => _bottomState();
}

class _bottomState extends State<bottom> {
  int index=0;GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  final screens=[
    BasicWidget(),
    FavoriteScreen(),
    SearchScreen(),
    CartPage(),
  ];
  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        height: 75,
        index: index,
        backgroundColor:Colors.blue.shade200,
        buttonBackgroundColor: Colors.white,
        color: Color.fromARGB(255, 124, 182, 230),
        animationDuration: const Duration(milliseconds: 600),
        onTap: (index){
          setState(() =>
          this.index=index,
          );
        },
        items:  [
          Icon(
            Icons.home,  color: Colors.green,
            size: 40,
          ),
          Icon(
            Icons.favorite,  color: Colors.red,
            size: 40,
          ),
          Icon(
            Icons.search,  color: Colors.orange,
            size: 40,
          ),
          Icon(
            Icons.shopping_cart_outlined,  color: Colors.black,
            size: 40,
          ),


        ],
      ),
      body: screens[index],
    );
  }
}
