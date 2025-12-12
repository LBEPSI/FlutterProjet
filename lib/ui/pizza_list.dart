import 'package:flutter/material.dart';
import '../models/pizza.dart';
import '../ui/share/appbar_widget.dart';
import '../ui/pizza_details.dart';

class PizzaList extends StatefulWidget {
  const PizzaList({super.key});

  @override
  State<PizzaList> createState() => _PizzaListState();
}

class _PizzaListState extends State<PizzaList> {
  final List<Pizza> _pizzas = [
    Pizza(1, 'Margherita', 'Tomate, mozzarella, basilic', 'assets/images/margherita.jpg', 8.0),
    Pizza(2, 'Reine', 'Jambon, champignons, fromage', 'assets/images/pizza-regina.jpg', 10.0),
    Pizza(3, '4 Fromages', 'Mozza, gorgonzola, chèvre', 'assets/images/pizza-4-fromages.jpg', 12.0),
    Pizza(4, 'Végétarienne', 'Légumes grillés, fromage', 'assets/images/pizza-vegetarienne.jpg', 11.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget('Notre Liste'),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _pizzas.length,
        itemBuilder: (context, index) {
          final pizza = _pizzas[index];
          return _buildRow(pizza);
        },
      ),
    );
  }

  Widget _buildRow(Pizza pizza) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Navigation vers le détail 
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PizzaDetails(pizza),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                pizza.image,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(height: 180, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  const Icon(Icons.local_pizza, color: Colors.purple),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(pizza.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(pizza.garniture, style: const TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                  Text('${pizza.price} €', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}