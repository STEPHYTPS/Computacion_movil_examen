import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class ProductoFormPage extends StatefulWidget {
  final Map<String, dynamic>? producto;
  const ProductoFormPage({super.key, this.producto});

  @override
  State<ProductoFormPage> createState() => _ProductoFormPageState();
}

class _ProductoFormPageState extends State<ProductoFormPage> {
  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final imageCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.producto != null) {
      nameCtrl.text = widget.producto!['product_name'];
      priceCtrl.text = widget.producto!['product_price'].toString();
      imageCtrl.text = widget.producto!['product_image'];
    }
  }

  Future<void> _save() async {
    if (nameCtrl.text.isEmpty || priceCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa todos los campos')),
      );
      return;
    }

    try {
      if (widget.producto == null) {
        await ApiService.addProducto({
          'product_name': nameCtrl.text,
          'product_price': int.parse(priceCtrl.text),
          'product_image': imageCtrl.text,
        });
      } else {
        await ApiService.editProducto({
          'product_id': widget.producto!['product_id'],
          'product_name': nameCtrl.text,
          'product_price': int.parse(priceCtrl.text),
          'product_image': imageCtrl.text,
          'product_state': 'Activo',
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
          widget.producto == null ? 'Nuevo Producto' : 'Editar Producto',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Precio'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: imageCtrl,
              decoration: const InputDecoration(labelText: 'URL Imagen'),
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
