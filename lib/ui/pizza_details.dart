import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pizza.dart';
import '../models/cart.dart';
import '../ui/share/appbar_widget.dart';
import '../ui/share/pizzeria_style.dart';

class PizzaDetails extends StatefulWidget {
  final Pizza pizza;
  const PizzaDetails(this.pizza, {super.key});

  @override
  State<PizzaDetails> createState() => _PizzaDetailsState();
}

class _PizzaDetailsState extends State<PizzaDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(widget.pizza.title),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              widget.pizza.image,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),

          Text('Recette', style: PizzeriaStyle.headerTextStyle),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 12),
            child: Text(widget.pizza.garniture),
          ),

          // Choix Pâte et Taille 
          Text('Pâte et taille sélectionnées', style: PizzeriaStyle.headerTextStyle),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: _buildDropDownPates()),
              const SizedBox(width: 10),
              Expanded(child: _buildDropDownTailles()),
            ],
          ),

          // Choix Sauce
          const SizedBox(height: 10),
          Text('Sauce sélectionnée', style: PizzeriaStyle.headerTextStyle),
          _buildDropDownSauces(),

          const SizedBox(height: 20),

          // Prix Total + Bouton Ajouter
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              color: Colors.grey[200],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('TOTAL', style: PizzeriaStyle.priceTotalTextStyle),
                Text('${widget.pizza.total.toStringAsFixed(2)} €', style: PizzeriaStyle.priceTotalTextStyle),
              ],
            ),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white
            ),
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Commander'),
            onPressed: () {
              // Ajout au panier via Provider 
              var cart = Provider.of<Cart>(context, listen: false);
              cart.addProduct(widget.pizza);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pizza ajoutée au panier !')),
              );
            },
          )
        ],
      ),
    );
  }

  // Helpers pour les Dropdowns (TD3)
  Widget _buildDropDownPates() {
    return DropdownButton<int>(
      isExpanded: true,
      value: widget.pizza.pate,
      items: _buildItems(Pizza.pates),
      onChanged: (value) {
        setState(() { widget.pizza.pate = value!; });
      },
    );
  }

  Widget _buildDropDownTailles() {
    return DropdownButton<int>(
      isExpanded: true,
      value: widget.pizza.taille,
      items: _buildItems(Pizza.tailles),
      onChanged: (value) {
        setState(() { widget.pizza.taille = value!; });
      },
    );
  }

  Widget _buildDropDownSauces() {
    return DropdownButton<int>(
      isExpanded: true,
      value: widget.pizza.sauce,
      items: _buildItems(Pizza.sauces),
      onChanged: (value) {
        setState(() { widget.pizza.sauce = value!; });
      },
    );
  }

  List<DropdownMenuItem<int>> _buildItems(List<OptionItem> options) {
    return options.map((option) {
      return DropdownMenuItem<int>(
        value: option.value,
        child: Text(option.name + (option.supplement > 0 ? " (+${option.supplement}€)" : "")),
      );
    }).toList();
  }
}