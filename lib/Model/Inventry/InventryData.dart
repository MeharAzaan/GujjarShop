class Inventrydata {
  final String product;
  final int quantity;
  final double price;
  final int stock;
  final DateTime expiryDate;
  Inventrydata({
    required this.stock,
    required this.product,
    required this.quantity,
    required this.price,
    required this.expiryDate,
  });
  static List<Inventrydata> dummyInventory = [
  Inventrydata(
    product: "Apple Juice",
    quantity: 50,
    price: 2.5,
    stock: 120,
    expiryDate: DateTime(2026, 5, 10),
  ),
  Inventrydata(
    product: "Milk Pack",
    quantity: 30,
    price: 1.8,
    stock: 80,
    expiryDate: DateTime(2026, 4, 20),
  ),
  Inventrydata(
    product: "Chocolate Barg",
    quantity: 100,
    price: 0.99,
    stock: 200,
    expiryDate: DateTime(2027, 1, 15),
  ),
  Inventrydata(
    product: "Biscuits",
    quantity: 70,
    price: 1.2,
    stock: 150,
    expiryDate: DateTime(2026, 8, 5),
  ),
  Inventrydata(
    product: "Soft Drink",
    quantity: 40,
    price: 3.0,
    stock: 90,
    expiryDate: DateTime(2026, 6, 30),
  ),
];

}
