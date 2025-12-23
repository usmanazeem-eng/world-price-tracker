class FuelModel {
  final String type; // petrol, diesel, lpg
  final String name;
  final double price;
  final double change;
  final double percent;
  final String unit; // e.g. "L", "gal", "10g", "tola"

  FuelModel({
    required this.type,
    required this.name,
    required this.price,
    required this.change,
    required this.percent,
    this.unit = "L",
  });
}
