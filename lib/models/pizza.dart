class OptionItem {
  final int value;
  final String name;
  final int supplement;

  OptionItem(this.value, this.name, {this.supplement = 0});
}

class Pizza {
  final int id;
  final String title;
  final String garniture;
  final String image;
  final double price;

  // Sélections utilisateur
  int pate = 0;
  int taille = 1;
  int sauce = 0;

  // Options statiques
  static final List<OptionItem> pates = [
    OptionItem(0, "Pâte fine"),
    OptionItem(1, "Pâte épaisse", supplement: 2),
  ];
  static final List<OptionItem> tailles = [
    OptionItem(0, "Small", supplement: -1),
    OptionItem(1, "Medium"),
    OptionItem(2, "Large", supplement: 2),
    OptionItem(3, "Extra Large", supplement: 4),
  ];
  static final List<OptionItem> sauces = [
    OptionItem(0, "Base Tomate"),
    OptionItem(1, "Sauce Samouraï", supplement: 2),
  ];

  Pizza(this.id, this.title, this.garniture, this.image, this.price);

  // Calcul du prix total
  double get total {
    double total = price;
    total += pates[pate].supplement;
    total += tailles[taille].supplement;
    total += sauces[sauce].supplement;
    return total;
  }
}