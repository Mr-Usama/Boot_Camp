import 'package:flutter/material.dart';
import 'package:untitled/old/menu_card.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
        backgroundColor: const Color(0xFF1E6AE1),
        iconTheme: const IconThemeData(color: Color(0xFFEDEFF0), size: 26),
        actionsIconTheme: const IconThemeData(
          color: Color(0xFFEDEFF0),
          size: 24,
        ),
        elevation: 6.0,
        shadowColor: const Color(0xFF010E29).withValues(alpha: 0.45),
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          'My Store',
          style: TextStyle(
            color: Color(0xFFEDEFF0),
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        leading: Icon(Icons.menu),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('Search Clicked')));
            },
          ),
          IconButton(
            icon: Badge(label: Text('5'), child: Icon(Icons.notifications)),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Notifications Clicked')));
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: ListView(
        children: [
          MenuCard(icon: Icons.egg, name: 'Anda', price: 50),
          MenuCard(icon: Icons.bakery_dining, name: 'Bread', price: 150),
          MenuCard(icon: Icons.lunch_dining, name: 'Roti', price: 15),
          MenuCard(icon: Icons.dinner_dining, name: 'Naan', price: 25),
          MenuCard(icon: Icons.coffee, name: 'Chaye', price: 100),
          MenuCard(icon: Icons.breakfast_dining, name: 'Pratha', price: 150),
          MenuCard(icon: Icons.soup_kitchen, name: 'Paye', price: 250),
          MenuCard(icon: Icons.rice_bowl, name: 'Chanay', price: 350),
          MenuCard(icon: Icons.fastfood, name: 'Pori', price: 150),
          MenuCard(icon: Icons.cake, name: 'Halwa', price: 250),
        ],
      ),
    );
  }
}
