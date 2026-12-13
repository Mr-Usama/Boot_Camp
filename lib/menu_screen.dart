import 'package:flutter/material.dart';
import 'package:untitled/item_details.dart';

import 'menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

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
        title: const Text(
          'My Store',
          style: TextStyle(
            color: Color(0xFFEDEFF0),
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('Menu Clicked')));
          },
          icon: const Icon(Icons.menu),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Search Clicked')));
            },
          ),
          IconButton(
            icon: const Badge(
              label: Text('5'),
              child: Icon(Icons.notifications),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications Clicked')),
              );
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: ListView.builder(
        itemCount: item.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Icon(
                item[index].icon,
                color: const Color(0xFF1E6AE1),
                size: 28,
              ),
              title: Text(
                item[index].name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              subtitle: Text(
                item[index].description,
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey.shade700,
                  fontSize: 13,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.black,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ItemDetails(item: item[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
