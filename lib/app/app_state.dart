import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../models/user.dart';

class AppState extends ChangeNotifier {
  AppUser? user;
  final Map<String, int> _cart = {};
  final List<FoodOrder> _orders = [];
  Map<String, int> get cart => Map.unmodifiable(_cart);
  List<FoodOrder> get orders => List.unmodifiable(_orders);
  int get cartCount => _cart.values.fold(0, (sum, n) => sum + n);
  double get cartTotal => _cart.entries.fold(
    0,
    (sum, entry) =>
        sum + products.firstWhere((p) => p.id == entry.key).price * entry.value,
  );

  void add(Product product) {
    _cart.update(product.id, (n) => n + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void remove(Product product) {
    final quantity = _cart[product.id] ?? 0;
    if (quantity <= 1) {
      _cart.remove(product.id);
    } else {
      _cart[product.id] = quantity - 1;
    }
    notifyListeners();
  }

  void signIn(String name, String email) {
    user = AppUser(name: name.trim(), email: email.trim());
    notifyListeners();
  }

  void signOut() {
    user = null;
    notifyListeners();
  }

  FoodOrder? placeOrder() {
    if (_cart.isEmpty) return null;
    final order = FoodOrder(
      id: 'UB${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      placedAt: DateTime.now(),
      total: cartTotal,
      items: _cart.entries
          .map(
            (entry) => OrderedItem(
              product: products.firstWhere((p) => p.id == entry.key),
              quantity: entry.value,
            ),
          )
          .toList(),
    );
    _orders.insert(0, order);
    _cart.clear();
    notifyListeners();
    return order;
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);
  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope is missing.');
    return scope!.notifier!;
  }
}
