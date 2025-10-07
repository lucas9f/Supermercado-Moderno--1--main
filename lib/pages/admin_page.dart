import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/product.dart';
import '../models/order.dart';
import '../services/data_service.dart';


class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Product> _products = [];
  List<Order> _orders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final products = await DataService.getProducts();
    final orders = await DataService.getOrders();
    
    setState(() {
      _products = products;
      _orders = orders;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Painel Administrativo'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.dashboard), text: 'Dashboard'),
            Tab(icon: Icon(Icons.inventory), text: 'Produtos'),
            Tab(icon: Icon(Icons.receipt_long), text: 'Pedidos'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildDashboard(),
                _buildProductsTab(),
                _buildOrdersTab(),
              ],
            ),
    );
  }

  Widget _buildDashboard() {
    final totalRevenue = _orders.fold(0.0, (sum, order) => sum + order.total);
    final totalProducts = _products.length;
    final totalOrders = _orders.length;
    final lowStockProducts = _products.where((p) => p.isLowStock).length;
    final pendingOrders = _orders.where((o) => o.status == OrderStatus.pending).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📊 Dashboard',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          // Cards de estatísticas
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildStatCard('Receita Total', 'R\$ ${totalRevenue.toStringAsFixed(2)}', Icons.attach_money, Colors.green),
              _buildStatCard('Total Produtos', '$totalProducts', Icons.inventory, Colors.blue),
              _buildStatCard('Total Pedidos', '$totalOrders', Icons.receipt, Colors.orange),
              _buildStatCard('Estoque Baixo', '$lowStockProducts', Icons.warning, Colors.red),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Pedidos pendentes
          if (pendingOrders > 0) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange),
              ),
              child: Row(
                children: [
                  const Icon(Icons.notifications, color: Colors.orange),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Você tem $pendingOrders pedido(s) pendente(s)',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          
          // Produtos com estoque baixo
          if (lowStockProducts > 0) ...[
            Text(
              '⚠️ Produtos com Estoque Baixo',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ..._products.where((p) => p.isLowStock).map((product) => Card(
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    product.imageUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(product.name),
                subtitle: Text('Estoque: ${product.stock}'),
                trailing: Text(
                  'R\$ ${product.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )),
          ],
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsTab() {
    return Column(
      children: [
        // Cabeçalho com botão de adicionar
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Produtos (${_products.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showProductForm(),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('Adicionar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        
        // Lista de produtos
        Expanded(
          child: ListView.builder(
            itemCount: _products.length,
            itemBuilder: (context, index) {
              final product = _products[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      product.imageUrl,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(product.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Categoria: ${product.category}'),
                      Text('Estoque: ${product.stock}'),
                      if (product.isLowStock)
                        Text(
                          'Estoque baixo!',
                          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'R\$ ${product.price.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'edit') {
                            _showProductForm(product: product);
                          } else if (value == 'delete') {
                            _deleteProduct(product);
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'edit',
                            child: Row(
                              children: [
                                Icon(Icons.edit),
                                SizedBox(width: 8),
                                Text('Editar'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete, color: Colors.red),
                                SizedBox(width: 8),
                                Text('Excluir'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersTab() {
    return Column(
      children: [
        // Cabeçalho
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pedidos (${_orders.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: _loadData,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ),
        
        // Lista de pedidos
        Expanded(
          child: ListView.builder(
            itemCount: _orders.length,
            itemBuilder: (context, index) {
              final order = _orders[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundColor: _getStatusColor(order.status),
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text('Pedido #${order.id.substring(0, 8)}'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cliente: ${order.customerName}'),
                      Text('Total: R\$ ${order.total.toStringAsFixed(2)}'),
                      Text('Status: ${order.statusText}'),
                    ],
                  ),
                  trailing: PopupMenuButton<OrderStatus>(
                    onSelected: (status) => _updateOrderStatus(order, status),
                    itemBuilder: (context) => OrderStatus.values.map((status) => PopupMenuItem(
                      value: status,
                      child: Text(_getStatusText(status)),
                    )).toList(),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Detalhes do cliente
                          Text(
                            'Detalhes do Cliente:',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text('Nome: ${order.customerName}'),
                          Text('Telefone: ${order.customerPhone}'),
                          Text('Endereço: ${order.customerAddress}'),
                          if (order.customerNotes != null)
                            Text('Observações: ${order.customerNotes}'),
                          const SizedBox(height: 16),
                          
                          // Itens do pedido
                          Text(
                            'Itens do Pedido:',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...order.items.map((item) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text('${item.product.name} (${item.quantity}x)'),
                                ),
                                Text('R\$ ${item.totalPrice.toStringAsFixed(2)}'),
                              ],
                            ),
                          )),
                          const Divider(),
                          
                          // Resumo financeiro
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Subtotal:'),
                              Text('R\$ ${order.subtotal.toStringAsFixed(2)}'),
                            ],
                          ),
                          if (order.discount > 0)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Desconto:'),
                                Text('-R\$ ${order.discount.toStringAsFixed(2)}'),
                              ],
                            ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Frete:'),
                              Text(order.shipping == 0 ? 'GRÁTIS' : 'R\$ ${order.shipping.toStringAsFixed(2)}'),
                            ],
                          ),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total:',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'R\$ ${order.total.toStringAsFixed(2)}',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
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
            },
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.confirmed:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.purple;
      case OrderStatus.shipped:
        return Colors.cyan;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
    }
  }

  String _getStatusText(OrderStatus status) {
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

  Future<void> _updateOrderStatus(Order order, OrderStatus newStatus) async {
    final updatedOrder = order.copyWith(status: newStatus);
    await DataService.updateOrder(updatedOrder);
    await _loadData();
  }

  void _showProductForm({Product? product}) {
    final isEditing = product != null;
    final nameController = TextEditingController(text: product?.name ?? '');
    final descriptionController = TextEditingController(text: product?.description ?? '');
    final priceController = TextEditingController(text: product?.price.toString() ?? '');
    final originalPriceController = TextEditingController(text: product?.originalPrice?.toString() ?? '');
    final stockController = TextEditingController(text: product?.stock.toString() ?? '');
    final unitController = TextEditingController(text: product?.unit ?? '');
    String selectedCategory = product?.category ?? 'Hortifruti';
    bool isOnSale = product?.isOnSale ?? false;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Editar Produto' : 'Adicionar Produto'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nome'),
              ),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                maxLines: 2,
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Preço'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: originalPriceController,
                decoration: const InputDecoration(labelText: 'Preço Original (opcional)'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: stockController,
                decoration: const InputDecoration(labelText: 'Estoque'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: unitController,
                decoration: const InputDecoration(labelText: 'Unidade (kg, L, unidade, etc.)'),
              ),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(labelText: 'Categoria'),
                items: const [
                  DropdownMenuItem(value: 'Hortifruti', child: Text('Hortifruti')),
                  DropdownMenuItem(value: 'Carnes', child: Text('Carnes')),
                  DropdownMenuItem(value: 'Laticínios', child: Text('Laticínios')),
                  DropdownMenuItem(value: 'Bebidas', child: Text('Bebidas')),
                  DropdownMenuItem(value: 'Limpeza', child: Text('Limpeza')),
                  DropdownMenuItem(value: 'Padaria', child: Text('Padaria')),
                  DropdownMenuItem(value: 'Congelados', child: Text('Congelados')),
                  DropdownMenuItem(value: 'Higiene', child: Text('Higiene')),
                ],
                onChanged: (value) {
                  selectedCategory = value!;
                },
              ),
              CheckboxListTile(
                title: const Text('Em promoção'),
                value: isOnSale,
                onChanged: (value) {
                  isOnSale = value!;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => _saveProduct(
              isEditing: isEditing,
              productId: product?.id,
              name: nameController.text,
              description: descriptionController.text,
              price: double.tryParse(priceController.text) ?? 0.0,
              originalPrice: originalPriceController.text.isEmpty ? null : double.tryParse(originalPriceController.text),
              stock: int.tryParse(stockController.text) ?? 0,
              unit: unitController.text,
              category: selectedCategory,
              isOnSale: isOnSale,
            ),
            child: Text(isEditing ? 'Salvar' : 'Adicionar'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveProduct({
    required bool isEditing,
    String? productId,
    required String name,
    required String description,
    required double price,
    double? originalPrice,
    required int stock,
    required String unit,
    required String category,
    required bool isOnSale,
  }) async {
    if (name.isEmpty || description.isEmpty || price <= 0 || stock < 0 || unit.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha todos os campos obrigatórios')),
      );
      return;
    }

    const uuid = Uuid();
    final product = Product(
      id: productId ?? uuid.v4(),
      name: name,
      description: description,
      price: price,
      originalPrice: originalPrice,
      category: category,
      unit: unit,
      stock: stock,
      rating: 4.0 + (DateTime.now().millisecondsSinceEpoch % 10) / 10,
      reviewCount: 10 + (DateTime.now().millisecondsSinceEpoch % 100),
      imageUrl: "https://pixabay.com/get/g2e7d2f3759e0a2c5402ace5fc4bd6eb972fe4f4a18dbc00702a99c916153b46f89161328e984811c368b19e77f9bb154_1280.jpg",
      isOnSale: isOnSale,
    );

    if (isEditing) {
      await DataService.updateProduct(product);
    } else {
      _products.add(product);
      await DataService.saveProducts(_products);
    }

    await _loadData();
    if (mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> _deleteProduct(Product product) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Tem certeza que deseja excluir o produto "${product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await DataService.deleteProduct(product.id);
      await _loadData();
    }
  }
}