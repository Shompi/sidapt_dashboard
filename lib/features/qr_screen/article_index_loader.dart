import 'dart:collection';
import 'package:flutter/services.dart';

class ArticleIndexLoader {
  ArticleIndexLoader._();

  static Future<SplayTreeMap<String, Product>> buildProductMap() async {
    final articlesString = await rootBundle.loadString(
      "lib/resources/article_index.csv",
    );

    final rows = articlesString.split("\n").skip(1).toList();

    final List<Product?> products = rows.map((item) {
      final values = item.split(":").toList();

      if (values.length < 4) {
        print("Malformed Row");
        return null;
      }

      if (values[0].isEmpty) return null;
      if (values[1].isEmpty) return null;
      if (values[2].isEmpty) return null;
      if (values[3].isEmpty) return null;

      return Product(values[0], values[1], values[2], values[3]);
    }).toList();

    SplayTreeMap<String, Product> _productMap = SplayTreeMap();

    for (var product in products) {

      if (product == null) continue;

      _productMap[product.codigo] = product;
    }

    return _productMap;
  }
}

class Product {
  const Product(
    this.codigo,
    this.descripcion,
    this.sku_proveedor,
    this.nombre_proveedor,
  );

  final String codigo;
  final String descripcion;
  final String? sku_proveedor;
  final String? nombre_proveedor;
}
