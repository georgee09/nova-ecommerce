import '../models/checkout_item_model.dart';

class CheckoutService {
  static const shippingAddress = '274 Nova Avenue, Lagos, NG';

  static const paymentMethods = [
    'Credit Card',
    'PayPal',
    'Cash on Delivery',
  ];

  static List<CheckoutItem> fetchOrderItems() {
    return [
      CheckoutItem(name: 'Wireless Headphones', quantity: 1, price: 199.00),
      CheckoutItem(name: 'Smart Watch', quantity: 1, price: 129.00),
      CheckoutItem(name: 'Travel Bag', quantity: 1, price: 79.00),
    ];
  }
}
