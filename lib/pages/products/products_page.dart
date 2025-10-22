import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product_model.dart';
import '../detail/detail_page.dart';
import '../home/favorite_provider.dart';
import '../order/order_page.dart';
import '../order/order_provider.dart';
import 'products_provider.dart';

class ProductsPage extends StatelessWidget {
  final String categoryId;
  const ProductsPage({super.key, required this.categoryId});

  void onTapBasket(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderPage()));
  }

  void openDetailPage(BuildContext context, Product product) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(product: product)));
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductsProvider(categoryId: categoryId),
      child: Consumer<ProductsProvider>(
        builder: (context, productsProvider, _) {
          final category = productsProvider.category;

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: Text(
                category.name,
                style: const TextStyle(color: Colors.black),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: GestureDetector(
                    onTap: () => onTapBasket(context),
                    child: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(Icons.shopping_cart, color: Colors.black, size: 35),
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
                            builder: (context, order, child) {
                              return Text(
                                order.orderNumber.toString(),
                                style: const TextStyle(color: Colors.white),
                              );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
            body: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
                childAspectRatio: 3 / 5,
              ),
              itemCount: category.products.length,
              itemBuilder: (context, index) {
                final product = category.products[index];
                return Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // #image + favorite
                        Expanded(
                          flex: 16,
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
                                    backgroundColor: isInCart
                                        ? Colors.red.shade600
                                        : Colors.green.shade600,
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
            ),
          );
        },
      ),
    );
  }
}
