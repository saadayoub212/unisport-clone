import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatelessWidget {
  final Function(int)? onTabChange;

  const MyBottomNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // White background
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: GNav(
          color: const Color(0xFF7E7E7E), // Grey for inactive tabs
          activeColor: Colors.black, // Black for active tabs
          tabBackgroundColor: const Color(0xFFEFEFEF), // Light grey for tab background
          tabBorderRadius: 10,
          gap: 8,
          onTabChange: (value) => onTabChange!(value),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          tabs: const [
            GButton(
              icon: Icons.shop,
              text: 'Shop',
            ),
            GButton(
              icon: Icons.shopping_cart_outlined,
              text: 'Cart',
            ),
            GButton(
              icon: Icons.history_sharp,
              text: 'History',
            ),
          ],
        ),
      ),
    );
  }
}
