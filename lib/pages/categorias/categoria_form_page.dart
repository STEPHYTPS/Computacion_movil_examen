import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class CategoriaFormPage extends StatefulWidget {
  final Map<String, dynamic>? categoria;

  const CategoriaFormPage({
    super.key,
    this.categoria, // 👈 ESTE ES EL PARÁMETRO CLAVE
  });

  @override
  State<CategoriaFormPage> createState() => _CategoriaFormPageState();
}

class _CategoriaFormPageState extends State<CategoriaFormPage> {
  final nameCtrl = TextEditingController();
  bool isActive = true;

  @override
  void initState() {
    super.initState();

    if (widget.categoria != null) {
      nameCtrl.text = widget.categoria!['category_name'];
      isActive = widget.categoria!['category_state'] == 'Activa';
    }
  }

  Future<void> _save() async {
    if (nameCtrl.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ingrese nombre')));
      return;
    }

    try {
      if (widget.categoria == null) {
        await ApiService.addCategoria({
          'category_name': nameCtrl.text,
          'category_state': isActive ? 'Activa' : 'Inactiva',
        });
      } else {
        await ApiService.editCategoria({
          'category_id': widget.categoria!['category_id'],
          'category_name': nameCtrl.text,
          'category_state': isActive ? 'Activa' : 'Inactiva',
        });
      }

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Error al guardar')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.categoria == null ? 'Nueva Categoría' : 'Editar Categoría',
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
                prefixIcon: Icon(Icons.category),
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Activa'),
              value: isActive,
              onChanged: (val) => setState(() => isActive = val),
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
