import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import 'proveedor_form_page.dart';

class ProveedoresListPage extends StatelessWidget {
  const ProveedoresListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Proveedores')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProveedorFormPage()),
          );
        },
      ),
      body: FutureBuilder<List<dynamic>>(
        future: ApiService.getProveedores(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final proveedores = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: proveedores.length,
            itemBuilder: (context, index) {
              final p = proveedores[index];

              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.local_shipping),
                  ),
                  title: Text(p['provider_name']),
                  subtitle: Text(p['provider_mail']),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
