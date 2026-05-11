import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class ProveedorFormPage extends StatefulWidget {
  final Map<String, dynamic>? proveedor;
  const ProveedorFormPage({super.key, this.proveedor});

  @override
  State<ProveedorFormPage> createState() => _ProveedorFormPageState();
}

class _ProveedorFormPageState extends State<ProveedorFormPage> {
  final nameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final mailCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.proveedor != null) {
      nameCtrl.text = widget.proveedor!['provider_name'];
      lastNameCtrl.text = widget.proveedor!['provider_last_name'] ?? '';
      mailCtrl.text = widget.proveedor!['provider_mail'];
    }
  }

  Future<void> _save() async {
    if (widget.proveedor == null) {
      // Crear nuevo proveedor
      await ApiService.addProveedor({
        'provider_name': nameCtrl.text,
        'provider_last_name': lastNameCtrl.text,
        'provider_mail': mailCtrl.text,
        'provider_state': 'Activo',
      });
    } else {
      // Editar proveedor existente
      await ApiService.editProveedor({
        'provider_id': widget.proveedor!['provider_id'],
        'provider_name': nameCtrl.text,
        'provider_last_name': lastNameCtrl.text,
        'provider_mail': mailCtrl.text,
        'provider_state': 'Activo',
      });
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.proveedor == null ? 'Nuevo Proveedor' : 'Editar Proveedor',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.badge),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: lastNameCtrl,
              decoration: const InputDecoration(
                labelText: 'Apellido',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: mailCtrl,
              decoration: const InputDecoration(
                labelText: 'Correo',
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Guardar'),
                onPressed: _save,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
