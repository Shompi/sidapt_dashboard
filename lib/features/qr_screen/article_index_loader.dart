import 'dart:collection';

import 'package:csv/csv.dart';
import 'package:flutter/services.dart';

class ArticleIndexLoader {
  ArticleIndexLoader._();

  static Future<SplayTreeMap<String, Product>> buildProductMap() async {
    final decoder = Csv(fieldDelimiter: ':');

    final csvData = await rootBundle.loadString(
      "lib/resources/article_index.csv",
    );

    final rows = decoder.decodeWithHeaders(csvData);
    SplayTreeMap<String, Product> _productMap = SplayTreeMap();

    final _products = rows.map((row) => Product.fromRow(row)).toList();

    for (var product in _products) {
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

  factory Product.fromRow(CsvRow row) {
    
    String? cell(int index) {
      if (index >= row.length) return null;
      final value = row[index]?.toString().trim();
      return (value == null || value.isEmpty) ? null : value;
    }

    return Product(
      cell(0)?.toUpperCase() ?? '',
      cell(1) ?? 'Código sin descripción.',
      cell(2),
      cell(3),
    );
  }
}
