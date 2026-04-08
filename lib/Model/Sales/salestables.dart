class Salestables{
  final int id;
  final String customerName;
  final String productName ;
  final int quantity ;
  final double price ;
  final double total ;
  final DateTime date ;
  Salestables({
    required this.id,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.total,
    required this.date,
    required this.customerName,
  });

}
List<Salestables> salesList = [
  Salestables(id: 1, customerName: 'John Doe', productName: 'Product A', quantity: 2, price: 10.0, total: 20.0, date: DateTime.now()),
  Salestables(id: 2, customerName: 'Jane Smith', productName: 'Product B', quantity: 1, price: 15.0, total: 15.0, date: DateTime.now()),
  Salestables(id: 3, customerName: 'Alice Johnson', productName: 'Product C', quantity: 3, price: 8.0, total: 24.0, date: DateTime.now()),
];