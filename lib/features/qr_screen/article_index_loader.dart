class ArticleIndexLoader {

  ArticleIndexLoader._();

  

}

class Product {
  const Product(
    this.codigo,
    this.descripcion,
    this.nombre_extranjero,
    this.codigo_proveedor,
    this.nombre_proveedor,
    this.grupo_sistema,
    this.familia,
    this.formato_compra,
    this.um_compra,
    this.expiracion,
    this.status_convenio,
  );

  final String codigo;
  final String descripcion;
  final String? nombre_extranjero;
  final String? codigo_proveedor;
  final String? nombre_proveedor;
  final String? grupo_sistema;
  final String? familia;
  final String? formato_compra;
  final String? um_compra;
  final String? expiracion;
  final String? status_convenio;

  factory Product.fromRow(Map<String, dynamic> row) {
    String? text(String key) {
      final value = row[key]?.toString().trim();
      return (value == null || value.isEmpty) ? null : value;
    }

    return Product(
      text('codigo')?.toUpperCase() ?? '',
      text('descripcion') ?? '',
      text('nombre_extranjero'),
      text('codigo_proveedor'),
      text('nombre_proveedor'),
      text('grupo_sistema'),
      text('familia'),
      text('formato_compra'),
      text('um_compra'),
      text('expiracion'),
      text('status_convenio'),
    );
  }
}
