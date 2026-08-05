// pages/home_page.dart

import 'package:flutter/material.dart';
import '../data/menu_data.dart';
import '../widgets/food_list_view.dart';
import 'shop_info_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ICT-Cafe'),
          actions: [
            IconButton(
              icon: const Icon(Icons.storefront),
              tooltip: 'Shop Info',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ShopInfoPage()),
                );
              },
            ),
          ],
          bottom: TabBar(
            labelStyle: const TextStyle(letterSpacing: 0),
            unselectedLabelStyle: const TextStyle(letterSpacing: 0),
            tabs: const [
              Tab(text: 'อาหารคาว', icon: Icon(Icons.rice_bowl)),
              Tab(text: 'อาหารหวาน', icon: Icon(Icons.icecream)),
              Tab(text: 'เครื่องดื่ม', icon: Icon(Icons.local_cafe)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            FoodListView(items: savoryMenu),
            FoodListView(items: dessertMenu),
            FoodListView(items: drinkMenu),
          ],
        ),
      ),
    );
  }
}
