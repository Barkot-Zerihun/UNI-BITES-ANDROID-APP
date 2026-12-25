import 'package:flutter/material.dart';
import '../../app/app_state.dart';
import '../../widgets/product_card.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final orders = AppStateScope.of(context).orders;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Your orders',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Your recent campus pickups.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 20),
          if (orders.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 100),
              child: Column(
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 52,
                    color: Color(0xFFB9C5BC),
                  ),
                  SizedBox(height: 14),
                  Text(
                    'No orders yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Your placed orders will show up here.',
                    style: TextStyle(color: muted),
                  ),
                ],
              ),
            )
          else
            for (final order in orders)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Order ${order.id}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: ink,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6F1EA),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Preparing',
                            style: TextStyle(
                              fontSize: 11,
                              color: brandGreen,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${order.placedAt.day}/${order.placedAt.month}/${order.placedAt.year} · Student Union pickup',
                      style: const TextStyle(fontSize: 12, color: muted),
                    ),
                    const Divider(height: 22),
                    for (final item in order.items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Text(
                              '${item.quantity} × ${item.product.name}',
                              style: const TextStyle(fontSize: 13, color: ink),
                            ),
                            const Spacer(),
                            Text(
                              '£${(item.product.price * item.quantity).toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 13, color: ink),
                            ),
                          ],
                        ),
                      ),
                    const Divider(height: 18),
                    Row(
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: ink,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '£${order.total.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: ink,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}
