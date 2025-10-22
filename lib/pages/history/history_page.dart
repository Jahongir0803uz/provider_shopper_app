import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shopper/models/product_model.dart';
import 'package:provider_shopper/pages/detail/detail_page.dart';
import 'package:provider_shopper/pages/home/favorite_provider.dart';
import 'package:provider_shopper/pages/order/order_provider.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  void openDetailPage(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "History",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Consumer<FavoriteProvider>(
        builder: (context, favoriteProvider, _) {
          final favorites = favoriteProvider.favorites;

          if (favorites.isEmpty) {
            return const Center(
              child: Text(
                "You don't have any favorites yet.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 3 / 5,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final product = favorites[index];
              return Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // image + heart
                      Expanded(
                        flex: 16,
                        child: GestureDetector(
                          onTap: () => openDetailPage(context, product),
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(product.images[0]),
                                fit: BoxFit.contain,
                              ),
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.topRight,
                                    child: Consumer<FavoriteProvider>(
                                      builder: (context, favoriteProvider, _) {
                                        final isFav = favoriteProvider.isFavorite(product);
                                        return GestureDetector(
                                          onTap: () => favoriteProvider.toggleFavorite(product),
                                          child: Container(
                                            margin: const EdgeInsets.all(8),
                                            height: 40,
                                            width: 40,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade200,
                                              borderRadius: BorderRadius.circular(25),
                                            ),
                                            child: Icon(
                                              isFav ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                                              color: isFav ? Colors.red : Colors.black,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                if (product.discount != null)
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.bottomLeft,
                                      child: Container(
                                        padding: const EdgeInsets.all(5),
                                        transform: Matrix4.rotationZ(-pi / 20),
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius: BorderRadius.circular(7.5),
                                        ),
                                        child: Text(
                                          "-${(product.discount! * 100).toStringAsFixed(0)} %",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // #title
                      Expanded(
                        flex: 4,
                        child: Text(
                          "${product.title} ${product.companyName}",
                          maxLines: 2,
                        ),
                      ),

                      // #price
                      Expanded(
                        flex: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (product.discount != null)
                              Text(
                                "${product.price} sum",
                                style: const TextStyle(
                                  fontSize: 13,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            Text(
                              "${product.discount != null ? (product.price - product.price * product.discount!).toStringAsFixed(0) : product.price} sum",
                              style: TextStyle(
                                fontSize: 15,
                                color: product.discount != null ? Colors.red : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // #basket
                      Expanded(
                        flex: 4,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Consumer<OrderProvider>(
                            builder: (context, provider, child) {
                              final isInCart = provider.checkProduct(product);
                              return ElevatedButton(
                                onPressed: () {
                                  if (isInCart) {
                                    provider.removeToCart(product);
                                  } else {
                                    provider.addToCart(product);
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  isInCart ? Colors.red.shade600 : Colors.green.shade600,
                                  elevation: 0,
                                  minimumSize: const Size(double.infinity, 30),
                                ),
                                child: Text(
                                  isInCart ? "Remove from cart" : "Add to cart",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
