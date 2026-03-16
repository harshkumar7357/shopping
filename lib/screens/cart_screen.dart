import 'package:eckart_clone/utilities/slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utilities/cart_controller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
      ),
      body:cart.cartItems.isEmpty
        ? const Center(child: Text('Your cart is empty',style: TextStyle(fontSize: 20),))
        : Column(
        children: [
          Expanded(child: ListView.builder(
              itemCount: cart.cartItems.length,
              itemBuilder: (context, index){
                final product = cart.cartItems[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading:
                    Image.network(
                      product.image[0],
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),

                    title: Text(product.name),
                    subtitle:
                    Text("₹ ${product.price.toStringAsFixed(2)}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        cart.removeFromCart(product);
                      },
                    ),
                  ),
                );
              })),
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "Total: ₹ ${cart.totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10),),
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    elevation: 95,
                    shadowColor: Colors.red.shade900
                  ),
                  child: const Text("Checkout"),
                ),

              ],
            ),
          )
        ],
      )
    );
  }
}
