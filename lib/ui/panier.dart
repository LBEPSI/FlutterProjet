import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart.dart';
import '../models/pizza.dart';

class Panier extends StatelessWidget {
  const Panier({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon Panier')),
      body: Consumer<Cart>( 
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return const Center(child: Text("Votre panier est vide"));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];
                    return ListTile(
                      leading: Image.asset(item.pizza.image, width: 50, height: 50, fit: BoxFit.cover),
                      title: Text(item.pizza.title),
                      subtitle: Text("Pâte: ${Pizza.pates[item.pizza.pate].name}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("x${item.quantity}"),
                          IconButton(
                            icon: const Icon(Icons.remove_circle),
                            onPressed: () => cart.removeProduct(item.pizza),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total TTC", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("${cart.totalPrice().toStringAsFixed(2)} €", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("VALIDER LE PANIER", style: TextStyle(color: Colors.white)),
                  onPressed: () {
                    debugPrint("Commande validée");
                  },
                ),
              )
            ],
          );
        },
      ),
    );
  }
}