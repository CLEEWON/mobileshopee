import 'package:flutter/material.dart';
import 'package:mobileaja/cart_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => CartModel(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Demo Provider",
      debugShowCheckedModeBanner: false,
      home: const ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product("Laptop"),
      Product("HP"),
      Product("CPU"),
      Product("GPU"),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk"),
        backgroundColor: Colors.amber,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 30),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CartPage())
                        );
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final produk = products[index];
          return ListTile(
            title: Text(produk.nama),
            trailing: IconButton(
              onPressed: () {
                Provider.of<CartModel>(context, listen: false).add(produk);
              },
              icon: Icon(Icons.add_shopping_cart),
            ),
          );
        },
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang Belanja"),
        backgroundColor: Colors.amber,
      ),
      body: Consumer<CartModel>(
        builder: (context, value, child) {
          if (value.items.isEmpty) {
            return Center(child: Text("Keranjang Masih Kosong"));
          }
          return ListView.builder(
            itemCount: value.items.length,
            itemBuilder: (context, index) {
              final item = value.items[index];
              return ListTile(
                title: Text(item.nama),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    Provider.of<CartModel>(context, listen: false).removeAt(index);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
