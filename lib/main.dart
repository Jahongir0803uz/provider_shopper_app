import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import 'pages/home/favorite_provider.dart';
import 'pages/home/home_provider.dart';
import 'pages/order/order_provider.dart';

// Pages
import 'pages/main/main_page.dart';

void main() {
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Provider Shopper',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.white,
        ),
        home: const MainPage(),
        routes: {
          MainPage.id: (context) => const MainPage(),
        },
      ),
    );
  }
}
