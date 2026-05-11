import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = "http://143.198.118.203:8100";
  static const String _user = "test";
  static const String _pass = "test2023";

  static String get basicAuth {
    final credentials = base64Encode(utf8.encode("$_user:$_pass"));
    return "Basic $credentials";
  }

  static Map<String, String> get headers => {
    "Content-Type": "application/json",
    "Authorization": basicAuth,
  };

  // ------------------ PRODUCTOS ------------------
  static Future<List<dynamic>> getProductos() async {
    final res = await http.get(
      Uri.parse("$_baseUrl/ejemplos/product_list_rest/"),
      headers: headers,
    );

    if (res.statusCode != 200) throw Exception("Error al cargar productos");
    return json.decode(res.body);
  }

  static Future<void> addProducto(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/product_add_rest/"),
      headers: headers,
      body: json.encode(data),
    );

    if (res.statusCode != 200) throw Exception("Error al crear producto");
  }

  static Future<void> editProducto(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/product_edit_rest/"),
      headers: headers,
      body: json.encode(data),
    );

    if (res.statusCode != 200) throw Exception("Error al editar producto");
  }

  static Future<void> deleteProducto(int id) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/product_del_rest/"),
      headers: headers,
      body: json.encode({"product_id": id}),
    );

    if (res.statusCode != 200) throw Exception("Error al eliminar producto");
  }

  // ------------------ CATEGORÍAS ------------------
  static Future<List<dynamic>> getCategorias() async {
    final res = await http.get(
      Uri.parse("$_baseUrl/ejemplos/category_list_rest/"),
      headers: headers,
    );

    if (res.statusCode != 200) throw Exception("Error al cargar categorías");
    return json.decode(res.body);
  }

  static Future<void> addCategoria(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/category_add_rest/"),
      headers: headers,
      body: json.encode(data),
    );

    if (res.statusCode != 200) throw Exception("Error al crear categoría");
  }

  static Future<void> editCategoria(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/category_edit_rest/"),
      headers: headers,
      body: json.encode(data),
    );

    if (res.statusCode != 200) throw Exception("Error al editar categoría");
  }

  static Future<void> deleteCategoria(int id) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/category_del_rest/"),
      headers: headers,
      body: json.encode({"category_id": id}),
    );

    if (res.statusCode != 200) throw Exception("Error al eliminar categoría");
  }

  // ------------------ PROVEEDORES ------------------
  static Future<List<dynamic>> getProveedores() async {
    final res = await http.get(
      Uri.parse("$_baseUrl/ejemplos/provider_list_rest/"),
      headers: headers,
    );

    if (res.statusCode != 200) throw Exception("Error al cargar proveedores");
    return json.decode(res.body);
  }

  static Future<void> addProveedor(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/provider_add_rest/"),
      headers: headers,
      body: json.encode(data),
    );

    if (res.statusCode != 200) throw Exception("Error al crear proveedor");
  }

  static Future<void> editProveedor(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/provider_edit_rest/"),
      headers: headers,
      body: json.encode(data),
    );

    if (res.statusCode != 200) throw Exception("Error al editar proveedor");
  }

  static Future<void> deleteProveedor(int id) async {
    final res = await http.post(
      Uri.parse("$_baseUrl/ejemplos/provider_del_rest/"),
      headers: headers,
      body: json.encode({"provider_id": id}),
    );

    if (res.statusCode != 200) throw Exception("Error al eliminar proveedor");
  }
}
