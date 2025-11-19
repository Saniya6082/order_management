import 'package:flutter/material.dart';
import 'package:order_management/provider/order_provider.dart' show OrderProvider;
import 'package:provider/provider.dart';
import 'screens/login_screen.dart';
import 'screens/order_list_screen.dart';
import 'screens/order_form_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OrderProvider(),
      child: MaterialApp(
        title: 'Order Management',
        theme: ThemeData(primarySwatch: Colors.blue),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const LoginScreen(),
          '/orderList': (context) => const OrderListScreen(),
          '/orderForm': (context) => const OrderFormScreen(),
        },
      ),
    );
  }
}