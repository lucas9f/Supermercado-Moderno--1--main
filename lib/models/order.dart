import 'cart_item.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  shipped,
  delivered,
  cancelled
}

class Order {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double discount;
  final double shipping;
  final double total;
  final DateTime createdAt;
  final String customerName;
  final String customerPhone;
  final String customerAddress;
  final String? customerNotes;
  final String? couponCode;
  final OrderStatus status;

  Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.shipping,
    required this.total,
    required this.createdAt,
    required this.customerName,
    required this.customerPhone,
    required this.customerAddress,
    this.customerNotes,
    this.couponCode,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'items': items.map((item) => item.toJson()).toList(),
    'subtotal': subtotal,
    'discount': discount,
    'shipping': shipping,
    'total': total,
    'createdAt': createdAt.toIso8601String(),
    'customerName': customerName,
    'customerPhone': customerPhone,
    'customerAddress': customerAddress,
    'customerNotes': customerNotes,
    'couponCode': couponCode,
    'status': status.name,
  };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'],
    items: (json['items'] as List).map((item) => CartItem.fromJson(item)).toList(),
    subtotal: json['subtotal'].toDouble(),
    discount: json['discount'].toDouble(),
    shipping: json['shipping'].toDouble(),
    total: json['total'].toDouble(),
    createdAt: DateTime.parse(json['createdAt']),
    customerName: json['customerName'],
    customerPhone: json['customerPhone'],
    customerAddress: json['customerAddress'],
    customerNotes: json['customerNotes'],
    couponCode: json['couponCode'],
    status: OrderStatus.values.firstWhere((e) => e.name == json['status']),
  );

  Order copyWith({
    String? id,
    List<CartItem>? items,
    double? subtotal,
    double? discount,
    double? shipping,
    double? total,
    DateTime? createdAt,
    String? customerName,
    String? customerPhone,
    String? customerAddress,
    String? customerNotes,
    String? couponCode,
    OrderStatus? status,
  }) => Order(
    id: id ?? this.id,
    items: items ?? this.items,
    subtotal: subtotal ?? this.subtotal,
    discount: discount ?? this.discount,
    shipping: shipping ?? this.shipping,
    total: total ?? this.total,
    createdAt: createdAt ?? this.createdAt,
    customerName: customerName ?? this.customerName,
    customerPhone: customerPhone ?? this.customerPhone,
    customerAddress: customerAddress ?? this.customerAddress,
    customerNotes: customerNotes ?? this.customerNotes,
    couponCode: couponCode ?? this.couponCode,
    status: status ?? this.status,
  );

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'Pendente';
      case OrderStatus.confirmed:
        return 'Confirmado';
      case OrderStatus.preparing:
        return 'Preparando';
      case OrderStatus.shipped:
        return 'Enviado';
      case OrderStatus.delivered:
        return 'Entregue';
      case OrderStatus.cancelled:
        return 'Cancelado';
    }
  }
}