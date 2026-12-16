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
      String codigo = "N/A";
      String descripcion = "N/A";
      String sku_proveedor = "N/A";
      String nombre_proveedor = "N/A";

      if (values.length < 4) {
        print("Malformed Row");
        print("$codigo $descripcion $sku_proveedor $nombre_proveedor");
        return null;
      }

      if (values[0].isNotEmpty) codigo = values[0];
      if (values[1].isNotEmpty) descripcion = values[1];
      if (values[2].isNotEmpty) sku_proveedor = values[2];
      if (values[3].isNotEmpty) nombre_proveedor = values[3];

      return Product(codigo, descripcion, sku_proveedor, nombre_proveedor);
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
  final String sku_proveedor;
  final String nombre_proveedor;
}
