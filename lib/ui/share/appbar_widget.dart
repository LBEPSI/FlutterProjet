import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/cart.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppBarWidget(this.title, {super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    var cart = context.watch<Cart>();

    return AppBar(
      title: Text(title),
      backgroundColor: Colors.purple,
      actions: [
        IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/panier');
          },
          icon: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.shopping_cart),
              if (cart.totalItems() > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      cart.totalItems().toString(),
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                )
            ],
          ),
        ),
      ],
    );
  }
}