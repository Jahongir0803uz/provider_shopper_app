import 'package:flutter/material.dart';
import 'package:provider_shopper/pages/home/home_provider.dart';
import 'package:provider_shopper/pages/order/order_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider_shopper/view/category_view.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Home", style: TextStyle(color: Colors.black)),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: IconButton(
                    onPressed: () => homeProvider.onTapBasket(context: context),
                    icon: const Icon(Icons.shopping_cart, size: 35, color: Colors.black),
                  ),
                ),
                Container(
                  height: 20,
                  width: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Consumer<OrderProvider>(
                    builder: (_, order, __) {
                      return Text(
                        order.orderNumber.toString(),
                        style: const TextStyle(color: Colors.white),
                      );
                    },
                  ),
                )
              ],
            ),
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: homeProvider.categories.length,
        shrinkWrap: true,
        itemBuilder: (_, index) {
          return CategoryView(category: homeProvider.categories[index]);
        },
      ),
    );
  }
}
