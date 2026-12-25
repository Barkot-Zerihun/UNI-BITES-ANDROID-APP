import 'product.dart';

class OrderedItem {
  const OrderedItem({required this.product, required this.quantity});
  final Product product;
  final int quantity;
}

class FoodOrder {
  const FoodOrder({
    required this.id,
    required this.placedAt,
    required this.total,
    required this.items,
  });
  final String id;
  final DateTime placedAt;
  final double total;
  final List<OrderedItem> items;
}
