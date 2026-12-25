import 'package:flutter/material.dart';
import '../../app/app_state.dart';
import '../../models/product.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final items = app.cart.entries.toList();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Your cart',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${app.cartCount} items · Student Union pickup',
            style: const TextStyle(color: muted),
          ),
          const SizedBox(height: 20),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 100),
              child: Column(
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 52,
                    color: Color(0xFFB9C5BC),
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Add something tasty from the menu.',
                    style: TextStyle(color: muted),
                  ),
                ],
              ),
            )
          else ...[
            for (final entry in items)
              _CartLine(
                product: products.firstWhere((p) => p.id == entry.key),
                quantity: entry.value,
                onMinus: () =>
                    app.remove(products.firstWhere((p) => p.id == entry.key)),
                onPlus: () =>
                    app.add(products.firstWhere((p) => p.id == entry.key)),
              ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  _priceRow('Subtotal', app.cartTotal),
                  const SizedBox(height: 8),
                  _priceRow('Pickup', 0),
                  const Divider(height: 22),
                  _priceRow('Total', app.cartTotal, bold: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: () {
                  final order = app.placeOrder();
                  if (order != null)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Order ${order.id} placed. Find it in Orders.',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: Text(
                  'Place order · £${app.cartTotal.toStringAsFixed(2)}',
                ),
                style: FilledButton.styleFrom(backgroundColor: brandGreen),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pay at pickup in this first draft.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: muted),
            ),
          ],
        ],
      ),
    );
  }
}

Widget _priceRow(String label, double price, {bool bold = false}) => Row(
  children: [
    Text(
      label,
      style: TextStyle(
        color: bold ? ink : muted,
        fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      ),
    ),
    const Spacer(),
    Text(
      '£${price.toStringAsFixed(2)}',
      style: TextStyle(
        color: ink,
        fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
      ),
    ),
  ],
);

class _CartLine extends StatelessWidget {
  const _CartLine({
    required this.product,
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
  });
  final Product product;
  final int quantity;
  final VoidCallback onMinus, onPlus;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
    ),
    child: Row(
      children: [
        Container(
          width: 54,
          height: 54,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: product.color,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Text(product.emoji, style: const TextStyle(fontSize: 27)),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.w700, color: ink),
              ),
              const SizedBox(height: 4),
              Text(
                '£${product.price.toStringAsFixed(2)} each',
                style: const TextStyle(fontSize: 12, color: muted),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onMinus,
          icon: const Icon(Icons.remove_circle_outline),
          visualDensity: VisualDensity.compact,
        ),
        Text('$quantity', style: const TextStyle(fontWeight: FontWeight.w700)),
        IconButton(
          onPressed: onPlus,
          icon: const Icon(Icons.add_circle_outline, color: brandGreen),
          visualDensity: VisualDensity.compact,
        ),
      ],
    ),
  );
}
