import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/api_service.dart';

class OrderProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Order> _orders = [];
  bool _loading = false;

  List<Order> get orders => _orders;
  bool get loading => _loading;

  /// Load all orders
  Future<void> loadOrders() async {
    print("[OrderProvider] loadOrders() CALLED");
    _loading = true;
    notifyListeners();

    try {
      final result = await _api.fetchOrders();
      _orders = result;
      print("[OrderProvider] Orders loaded → length: ${_orders.length}");
    } catch (e) {
      print("[OrderProvider] ERROR in loadOrders(): $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Add a new order (prevents duplicates)
  Future<void> addOrder(Order order) async {
    print("[OrderProvider] addOrder() CALLED");

    // Prevent duplicate local insert
    if (_orders.any((o) => o.id == order.id)) {
      print("[OrderProvider] Duplicate detected → skipping insert: ${order.id}");
      return;
    }

    _loading = true;
    notifyListeners();

    try {
      final created = await _api.addOrder(order);

      // Replace temp ID with API response ID if needed
      final idx = _orders.indexWhere((o) => o.id == order.id);
      if (idx != -1) {
        _orders[idx] = created;
      } else {
        _orders.insert(0, created);
      }

      print("[OrderProvider] Order added → length: ${_orders.length}");
    } catch (e) {
      print("[OrderProvider] ERROR addOrder(): $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Update existing order
  Future<void> updateOrder(Order order) async {
    print("[OrderProvider] updateOrder() CALLED");
    _loading = true;
    notifyListeners();

    try {
      final updated = await _api.updateOrder(order);

      final idx = _orders.indexWhere((o) => o.id == updated.id);
      if (idx != -1) {
        _orders[idx] = updated;
        print("[OrderProvider] Order updated at index: $idx");
      } else {
        // If not found, insert at top
        _orders.insert(0, updated);
        print("[OrderProvider] Order inserted at top → length: ${_orders.length}");
      }
    } catch (e) {
      print("[OrderProvider] ERROR updateOrder(): $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Delete order by ID
  Future<void> deleteOrder(String id) async {
    print("[OrderProvider] deleteOrder() CALLED with ID: $id");
    _loading = true;
    notifyListeners();

    try {
      await _api.deleteOrder(id);
      _orders.removeWhere((o) => o.id == id);
      print("[OrderProvider] After delete → length: ${_orders.length}");
    } catch (e) {
      print("[OrderProvider] ERROR deleteOrder(): $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
