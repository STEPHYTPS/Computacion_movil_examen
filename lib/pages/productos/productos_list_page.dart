import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import 'producto_form_page.dart';

class ProductosListPage extends StatefulWidget {
  const ProductosListPage({super.key});

  @override
  State<ProductosListPage> createState() => _ProductosListPageState();
}

class _ProductosListPageState extends State<ProductosListPage> {
  late Future<List<dynamic>> _futureProductos;

  @override
  void initState() {
    super.initState();
    _loadProductos();
  }

  void _loadProductos() {
    _futureProductos = ApiService.getProductos();
  }

  Future<void> _deleteProducto(int id) async {
    final confirm = await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text('¿Seguro que deseas eliminar este producto?'),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context, false),
          ),
          ElevatedButton(
            child: const Text('Eliminar'),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await ApiService.deleteProducto(id);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Producto eliminado')));
        setState(() => _loadProductos());
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Error al eliminar')));
      }
    }
  }

  Future<void> _goToForm({Map<String, dynamic>? producto}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductoFormPage(producto: producto)),
    );
    setState(() => _loadProductos());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _goToForm(),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _futureProductos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar productos'));
          }

          final productos = snapshot.data ?? [];

          if (productos.isEmpty) {
            return const Center(child: Text('No hay productos disponibles'));
          }

          return RefreshIndicator(
            onRefresh: () async => setState(() => _loadProductos()),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final p = productos[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Image.network(
                      p['product_image'],
                      width: 50,
                      errorBuilder: (_, _, _) => const Icon(Icons.image),
                    ),
                    title: Text(p['product_name']),
                    subtitle: Text('\$${p['product_price']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _goToForm(producto: p),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteProducto(p['product_id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
