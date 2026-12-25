import 'package:flutter/material.dart';
import '../../app/app_state.dart';
import '../../models/product.dart';
import '../../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final name = app.user?.name.split(' ').first ?? 'there';
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            children: [
              const Icon(Icons.restaurant, color: brandGreen, size: 25),
              const SizedBox(width: 9),
              const Text(
                'UNI BITES',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                  color: brandGreen,
                ),
              ),
              const Spacer(),
              CircleAvatar(
                backgroundColor: const Color(0xFFE6F1EA),
                child: Text(
                  name.isEmpty ? 'U' : name[0].toUpperCase(),
                  style: const TextStyle(
                    color: brandGreen,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'Hey, $name 👋',
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 5),
          const Text('What sounds good today?', style: TextStyle(color: muted)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: brandGreen,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'GOOD FOOD, LESS WAITING',
                  style: TextStyle(
                    color: Color(0xFFCDE4D4),
                    fontSize: 11,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Your campus favourites\nare just a few taps away.',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 21,
                    height: 1.25,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.schedule, color: Colors.white70, size: 16),
                    SizedBox(width: 5),
                    Text(
                      'Pick up in about 10–15 min',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Popular today',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 12),
          for (final product in products.where((p) => p.isPopular)) ...[
            ProductCard(product: product, onAdd: () => app.add(product)),
            const SizedBox(height: 11),
          ],
          const SizedBox(height: 10),
          const Text(
            'Made for campus, ready when you are.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
