class Order {
  String id;
  String customerName;
  String product;
  int quantity;
  String status; // e.g. pending, processing, completed
  DateTime createdAt;


  Order({
    required this.id,
    required this.customerName,
    required this.product,
    required this.quantity,
    required this.status,
    required this.createdAt,
  });


  factory Order.fromJson(Map<String, dynamic> json) {
    print("[Order.fromJson] json received: $json");

    return Order(
      id: json['id'].toString(),
      customerName: json['customerName'] ?? json['orderName'] ?? '',
      product: json['product'] ?? json['productName'] ?? '',
      quantity: json['quantity'] ?? json['qty'] ?? 1,
      status: json['status'] ?? 'pending',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }




  Map<String, dynamic> toJson() => {
    'id': id,
    'customerName': customerName,
    'product': product,
    'quantity': quantity,
    'status': status,
    'createdAt': createdAt.toIso8601String(),
  };
}