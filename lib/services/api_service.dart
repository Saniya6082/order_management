import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order.dart';

class ApiService {
  static const String API_BASE = "https://6925627682b59600d7236778.mockapi.io";

  // ---------------- FETCH ORDERS ----------------
  Future<List<Order>> fetchOrders() async {
    print("\n========================================");
    print("[API] fetchOrders() CALLED");
    print("[API] GET → $API_BASE/orderName");

    final res = await http.get(Uri.parse("$API_BASE/orderName"));

    print("[API] Fetch Orders STATUS: ${res.statusCode}");
    print("[API] Fetch Orders RAW RESPONSE: ${res.body}");

    if (res.statusCode == 200) {
      try {
        final data = json.decode(res.body) as List;
        print("[API] Total Orders Fetched: ${data.length}");
        print("========================================\n");
        return data.map((e) => Order.fromJson(e)).toList();
      } catch (e) {
        print("[API] JSON PARSE ERROR in fetchOrders(): $e");
        rethrow;
      }
    }

    print("[API] ERROR → Failed to load orders");
    throw Exception("Failed to load orders");
  }

  // ---------------- ADD ORDER ----------------
  Future<Order> addOrder(Order order) async {
    print("\n========================================");
    print("[API] addOrder() CALLED");
    print("[API] POST → $API_BASE/orderName");
    print("[API] REQUEST BODY: ${jsonEncode(order.toJson())}");

    final res = await http.post(
      Uri.parse("$API_BASE/orderName"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(order.toJson()),
    );

    print("[API] Add Order STATUS: ${res.statusCode}");
    print("[API] Add Order RAW RESPONSE: ${res.body}");

    try {
      final obj = Order.fromJson(json.decode(res.body));
      print("[API] Order Added Successfully (ID: ${obj.id})");
      print("========================================\n");
      return obj;
    } catch (e) {
      print("[API] JSON PARSE ERROR in addOrder(): $e");
      rethrow;
    }
  }

  // ---------------- UPDATE ORDER ----------------
  Future<Order> updateOrder(Order order) async {
    print("\n========================================");
    print("[API] updateOrder() CALLED");
    print("[API] PUT → $API_BASE/orderName/${order.id}");
    print("[API] REQUEST BODY: ${jsonEncode(order.toJson())}");

    final res = await http.put(
      Uri.parse("$API_BASE/orderName/${order.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(order.toJson()),
    );

    print("[API] Update Order STATUS: ${res.statusCode}");
    print("[API] Update Order RAW RESPONSE: ${res.body}");

    try {
      final obj = Order.fromJson(json.decode(res.body));
      print("[API] Order Updated Successfully (ID: ${obj.id})");
      print("========================================\n");
      return obj;
    } catch (e) {
      print("[API] JSON PARSE ERROR in updateOrder(): $e");
      rethrow;
    }
  }

  // ---------------- DELETE ORDER ----------------
  Future<void> deleteOrder(String id) async {
    print("\n========================================");
    print("[API] deleteOrder() CALLED");
    print("[API] DELETE → $API_BASE/orderName/$id");

    final res = await http.delete(Uri.parse("$API_BASE/orderName/$id"));

    print("[API] Delete Order STATUS: ${res.statusCode}");

    if (res.statusCode == 200 || res.statusCode == 204) {
      print("[API] Order Deleted Successfully (ID: $id)");
    } else {
      print("[API] ERROR deleting order. Response: ${res.body}");
    }

    print("========================================\n");
  }
}
