import 'package:flutter/foundation.dart';
import 'pizza.dart';

class CartItem {
  final Pizza pizza;
  int quantity;

  CartItem(this.pizza, [this.quantity = 1]);
}

class Cart extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int totalItems() => _items.length;

  double totalPrice() {
    double total = 0.0;
    for (var item in _items) {
      total += (item.pizza.total * item.quantity);
    }
    return total;
  }

  void addProduct(Pizza pizza) {
    // On cherche si la pizza existe déjà
    int index = _items.indexWhere((element) => element.pizza.id == pizza.id);

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(pizza));
    }
    notifyListeners();
  }

  void removeProduct(Pizza pizza) {
    int index = _items.indexWhere((element) => element.pizza.id == pizza.id);
    if (index != -1) {
      _items.removeAt(index);
      notifyListeners();
    }
  }
}