import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/product.dart';
import '../models/order.dart';


class DataService {
  static const String _productsKey = 'products';
  static const String _ordersKey = 'orders';
  static const _uuid = Uuid();

  static Future<List<Product>> getProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final productsJson = prefs.getString(_productsKey);
    
    if (productsJson == null) {
      final products = await _generateSampleProducts();
      await saveProducts(products);
      return products;
    }
    
    final List<dynamic> productsList = json.decode(productsJson);
    return productsList.map((json) => Product.fromJson(json)).toList();
  }

  static Future<void> saveProducts(List<Product> products) async {
    final prefs = await SharedPreferences.getInstance();
    final productsJson = json.encode(products.map((p) => p.toJson()).toList());
    await prefs.setString(_productsKey, productsJson);
  }

  static Future<List<Order>> getOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersJson = prefs.getString(_ordersKey);
    
    if (ordersJson == null) return [];
    
    final List<dynamic> ordersList = json.decode(ordersJson);
    return ordersList.map((json) => Order.fromJson(json)).toList();
  }

  static Future<void> saveOrder(Order order) async {
    final orders = await getOrders();
    orders.add(order);
    await saveOrders(orders);
  }

  static Future<void> saveOrders(List<Order> orders) async {
    final prefs = await SharedPreferences.getInstance();
    final ordersJson = json.encode(orders.map((o) => o.toJson()).toList());
    await prefs.setString(_ordersKey, ordersJson);
  }

  static Future<void> updateOrder(Order updatedOrder) async {
    final orders = await getOrders();
    final index = orders.indexWhere((o) => o.id == updatedOrder.id);
    if (index != -1) {
      orders[index] = updatedOrder;
      await saveOrders(orders);
    }
  }

  static Future<void> updateProduct(Product updatedProduct) async {
    final products = await getProducts();
    final index = products.indexWhere((p) => p.id == updatedProduct.id);
    if (index != -1) {
      products[index] = updatedProduct;
      await saveProducts(products);
    }
  }

  static Future<void> deleteProduct(String productId) async {
    final products = await getProducts();
    products.removeWhere((p) => p.id == productId);
    await saveProducts(products);
  }

  static Future<List<Product>> _generateSampleProducts() async {
    final categories = [
      {'name': 'Hortifruti', 'color': 'green'},
      {'name': 'Carnes', 'color': 'red'},
      {'name': 'Laticínios', 'color': 'blue'},
      {'name': 'Bebidas', 'color': 'orange'},
      {'name': 'Limpeza', 'color': 'purple'},
      {'name': 'Padaria', 'color': 'brown'},
      {'name': 'Congelados', 'color': 'cyan'},
      {'name': 'Higiene', 'color': 'pink'},
    ];

    final products = <Product>[];
// Hortifruti
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Banana Prata',
        description: 'Bananas frescas e doces, ricas em potássio',
        price: 3.99,
        originalPrice: 4.99,
        category: 'Hortifruti',
        unit: 'kg',
        stock: 25,
        rating: 4.5,
        reviewCount: 120,
        imageUrl: "https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Maçã Fuji',
        description: 'Maçãs crocantes e suculentas, ideais para lanches',
        price: 6.99,
        category: 'Hortifruti',
        unit: 'kg',
        stock: 30,
        rating: 4.7,
        reviewCount: 89,
        imageUrl: "https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Tomate Salada',
        description: 'Tomates frescos e vermelhos, perfeitos para saladas',
        price: 4.50,
        originalPrice: 5.50,
        category: 'Hortifruti',
        unit: 'kg',
        stock: 15,
        rating: 4.3,
        reviewCount: 67,
        imageUrl: "https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Alface Americana',
        description: 'Alface crocante e fresca, rica em vitaminas',
        price: 2.99,
        category: 'Hortifruti',
        unit: 'unidade',
        stock: 20,
        rating: 4.2,
        reviewCount: 45,
        imageUrl: "https://images.unsplash.com/photo-1622205313162-be1d5712a43f?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
    ]);

    // Carnes
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Picanha Bovina',
        description: 'Picanha macia e suculenta, perfeita para churrasco',
        price: 45.99,
        originalPrice: 52.99,
        category: 'Carnes',
        unit: 'kg',
        stock: 8,
        rating: 4.8,
        reviewCount: 156,
        imageUrl: "https://images.unsplash.com/photo-1558030006-450675393462?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Peito de Frango',
        description: 'Peito de frango sem osso, ideal para dietas',
        price: 12.99,
        category: 'Carnes',
        unit: 'kg',
        stock: 12,
        rating: 4.4,
        reviewCount: 78,
        imageUrl: "https://images.unsplash.com/photo-1604503468506-a8da13d82791?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Carne Moída',
        description: 'Carne moída fresca, primeira qualidade',
        price: 18.99,
        category: 'Carnes',
        unit: 'kg',
        stock: 10,
        rating: 4.6,
        reviewCount: 92,
        imageUrl: "https://images.unsplash.com/photo-1529692236671-f1f6cf9683ba?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
    ]);

    // Laticínios
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Leite Integral',
        description: 'Leite integral fresco, rico em cálcio',
        price: 4.99,
        originalPrice: 5.99,
        category: 'Laticínios',
        unit: 'L',
        stock: 35,
        rating: 4.5,
        reviewCount: 234,
        imageUrl: "https://images.unsplash.com/photo-1563636619-e9143da7973b?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Queijo Mussarela',
        description: 'Queijo mussarela fatiado, ideal para sanduíches',
        price: 8.99,
        category: 'Laticínios',
        unit: 'pacote',
        stock: 22,
        rating: 4.3,
        reviewCount: 145,
        imageUrl: "https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Iogurte Natural',
        description: 'Iogurte natural sem açúcar, rico em probióticos',
        price: 3.49,
        category: 'Laticínios',
        unit: 'unidade',
        stock: 40,
        rating: 4.4,
        reviewCount: 98,
        imageUrl: "https://images.unsplash.com/photo-1488477181946-6428a0291777?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
    ]);

    // Bebidas
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Suco de Laranja',
        description: 'Suco de laranja natural, sem conservantes',
        price: 6.99,
        originalPrice: 8.99,
        category: 'Bebidas',
        unit: 'L',
        stock: 28,
        rating: 4.6,
        reviewCount: 167,
        imageUrl: "https://images.unsplash.com/photo-1621506289937-a8e4df240d0b?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Refrigerante Cola',
        description: 'Refrigerante cola gelado, sabor original',
        price: 4.99,
        category: 'Bebidas',
        unit: 'L',
        stock: 50,
        rating: 4.2,
        reviewCount: 312,
        imageUrl: "https://images.unsplash.com/photo-1581636625402-29b2a704ef13?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Água Mineral',
        description: 'Água mineral natural, sem gás',
        price: 1.99,
        category: 'Bebidas',
        unit: 'L',
        stock: 80,
        rating: 4.1,
        reviewCount: 89,
        imageUrl: "https://images.unsplash.com/photo-1548839140-29a749e1cf4d?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
    ]);

    // Limpeza
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Detergente Neutro',
        description: 'Detergente neutro para lavar louças',
        price: 2.99,
        originalPrice: 3.99,
        category: 'Limpeza',
        unit: 'unidade',
        stock: 45,
        rating: 4.3,
        reviewCount: 78,
        imageUrl: "https://images.unsplash.com/photo-1563453392212-326f5e854473?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Papel Higiênico',
        description: 'Papel higiênico macio, folha dupla',
        price: 12.99,
        category: 'Limpeza',
        unit: 'pacote',
        stock: 30,
        rating: 4.4,
        reviewCount: 156,
        imageUrl: "https://images.unsplash.com/photo-1583947215259-38e31be8751f?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
    ]);

    // Padaria
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Pão Francês',
        description: 'Pão francês fresquinho, crocante por fora',
        price: 8.99,
        category: 'Padaria',
        unit: 'kg',
        stock: 15,
        rating: 4.7,
        reviewCount: 234,
        imageUrl: "https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Bolo de Chocolate',
        description: 'Bolo de chocolate caseiro, muito saboroso',
        price: 15.99,
        originalPrice: 18.99,
        category: 'Padaria',
        unit: 'unidade',
        stock: 8,
        rating: 4.8,
        reviewCount: 89,
        imageUrl: "https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
    ]);

    // Congelados
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Pizza Margherita',
        description: 'Pizza margherita congelada, molho especial',
        price: 12.99,
        category: 'Congelados',
        unit: 'unidade',
        stock: 20,
        rating: 4.5,
        reviewCount: 145,
        imageUrl: "https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Sorvete Napolitano',
        description: 'Sorvete napolitano cremoso, 3 sabores',
        price: 9.99,
        originalPrice: 12.99,
        category: 'Congelados',
        unit: 'unidade',
        stock: 25,
        rating: 4.6,
        reviewCount: 198,
        imageUrl: "https://images.unsplash.com/photo-1567206563064-6f60f40a2b57?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
    ]);

    // Higiene
    products.addAll([
      Product(
        id: _uuid.v4(),
        name: 'Shampoo Anticaspa',
        description: 'Shampoo anticaspa, cabelos saudáveis',
        price: 8.99,
        category: 'Higiene',
        unit: 'unidade',
        stock: 35,
        rating: 4.4,
        reviewCount: 123,
        imageUrl: "https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=400&h=400&fit=crop",
        isOnSale: false,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Sabonete Líquido',
        description: 'Sabonete líquido hidratante para as mãos',
        price: 5.99,
        originalPrice: 7.99,
        category: 'Higiene',
        unit: 'unidade',
        stock: 28,
        rating: 4.3,
        reviewCount: 87,
        imageUrl: "https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400&h=400&fit=crop",
        isOnSale: true,
      ),
    ]);

    return products;
  }

  static Map<String, double> getCoupons() => {
    'DESCONTO10': 0.10,
    'PRIMEIRACOMPRA': 0.15,
    'FRETE5': 0.05,
    'CLIENTE20': 0.20,
    'FRESH15': 0.15,
  };}