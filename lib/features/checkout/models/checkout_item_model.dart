class CheckoutItem {
  final String name;
  final int quantity;
  final double price;

  CheckoutItem({
    required this.name,
    required this.quantity,
    required this.price,
  });

  double get total => quantity * price;
}
