import 'package:flutter/material.dart';
import 'login_page.dart';
import 'productos/productos_list_page.dart';
import 'categorias/categorias_list_page.dart';
import 'proveedores/proveedores_list_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget menuCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget page,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, size: 32, color: Colors.indigo),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bienvenido',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Seleccione un módulo para continuar',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Módulos
            menuCard(
              context: context,
              title: 'Productos',
              icon: Icons.inventory_2,
              page: const ProductosListPage(),
            ),
            menuCard(
              context: context,
              title: 'Categorías',
              icon: Icons.category,
              page: const CategoriasListPage(),
            ),
            menuCard(
              context: context,
              title: 'Proveedores',
              icon: Icons.local_shipping,
              page: const ProveedoresListPage(),
            ),
          ],
        ),
      ),
    );
  }
}
