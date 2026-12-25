import 'package:flutter/material.dart';

import '../../app/app_state.dart';
import '../../models/product.dart';
import '../../widgets/product_card.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String category = 'All';
  String query = '';
  final search = TextEditingController();
  final categories = const [
    'All',
    'Popular',
    'Mains',
    'Bowls',
    'Snacks',
    'Drinks',
  ];

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final shown = products.where((product) {
      final inCategory =
          category == 'All' ||
          (category == 'Popular'
              ? product.isPopular
              : product.category == category);
      final matchesQuery = '${product.name} ${product.description}'
          .toLowerCase()
          .contains(query.toLowerCase());
      return inCategory && matchesQuery;
    }).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _brandHeader()),
          SliverToBoxAdapter(child: _intro),
          SliverToBoxAdapter(child: _searchField()),
          SliverToBoxAdapter(child: _categoryPicker()),
          SliverToBoxAdapter(child: _sectionHeading(shown.length)),
          if (shown.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: Text('No items found. Try another search.')),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              sliver: SliverList.separated(
                itemCount: shown.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final product = shown[index];
                  return ProductCard(
                    product: product,
                    onAdd: () {
                      app.add(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.name} added to cart'),
                          duration: const Duration(milliseconds: 800),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _brandHeader() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
    child: Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: brandGreen,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.restaurant, color: Colors.white),
        ),
        const SizedBox(width: 11),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'UNI BITES',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
                color: brandGreen,
              ),
            ),
            Text(
              'Campus kitchen',
              style: TextStyle(fontSize: 12, color: muted),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_rounded),
          style: IconButton.styleFrom(backgroundColor: Colors.white),
        ),
      ],
    ),
  );

  Widget get _intro => const Padding(
    padding: EdgeInsets.fromLTRB(20, 22, 20, 17),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good food,',
          style: TextStyle(
            fontSize: 30,
            height: 1.1,
            fontWeight: FontWeight.w800,
            color: ink,
            letterSpacing: -0.8,
          ),
        ),
        Text(
          'right on campus.',
          style: TextStyle(
            fontSize: 30,
            height: 1.1,
            fontWeight: FontWeight.w800,
            color: brandGreen,
            letterSpacing: -0.8,
          ),
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Icon(Icons.location_on_outlined, size: 17, color: brandGreen),
            SizedBox(width: 4),
            Text(
              'Student Union',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: ink,
              ),
            ),
            SizedBox(width: 10),
            Text(
              '·  Ready in 10–15 min',
              style: TextStyle(fontSize: 13, color: muted),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _searchField() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 17),
    child: TextField(
      controller: search,
      onChanged: (value) => setState(() => query = value),
      decoration: InputDecoration(
        hintText: 'Search dishes...',
        hintStyle: const TextStyle(color: muted, fontSize: 14),
        prefixIcon: const Icon(Icons.search_rounded, color: muted),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFECEEEA)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFECEEEA)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: brandGreen, width: 1.3),
        ),
      ),
    ),
  );

  Widget _categoryPicker() => SizedBox(
    height: 42,
    child: ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      separatorBuilder: (_, __) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        final value = categories[index];
        final selected = category == value;
        return ChoiceChip(
          label: Text(value),
          selected: selected,
          showCheckmark: false,
          onSelected: (_) => setState(() => category = value),
          labelStyle: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : ink,
          ),
          backgroundColor: Colors.white,
          selectedColor: brandGreen,
          side: BorderSide(
            color: selected ? brandGreen : const Color(0xFFE7EAE6),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        );
      },
    ),
  );

  Widget _sectionHeading(int count) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
    child: Row(
      children: [
        const Text(
          'The menu',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: ink,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$count items',
          style: const TextStyle(fontSize: 12, color: muted),
        ),
      ],
    ),
  );
}
