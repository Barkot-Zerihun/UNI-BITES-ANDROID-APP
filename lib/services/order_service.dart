import '../models/order.dart';

class OrderService {
  // The first draft stores orders in AppState; this service is the seam for an API later.
  String newOrderId() =>
      'UB${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
  String statusFor(FoodOrder order) => 'Preparing';
}
