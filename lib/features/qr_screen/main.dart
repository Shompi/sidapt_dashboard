import 'dart:collection';

import 'package:material_ui/material_ui.dart';
import 'package:sidapt_dashboard/features/qr_screen/article_index_loader.dart';
import 'package:sidapt_dashboard/features/qr_screen/qr_code.dart';

class MyCustomFormWithQr extends StatefulWidget {
  const MyCustomFormWithQr({super.key});

  @override
  State<MyCustomFormWithQr> createState() => _MyCustomFormWithQrState();
}

class _MyCustomFormWithQrState extends State<MyCustomFormWithQr> {
  String _qrData = "";
  final TextEditingController _textController = TextEditingController();
  SplayTreeMap<String, Product>? _productIndex;
  Product? _foundProduct;

  @override
  void initState() {
    super.initState();
    _textController.text = _qrData;

    ArticleIndexLoader.buildProductMap().then((map) {
      if (!mounted) return;
      print("Article Map Loaded with ${map.length} entries");
      print("First Entry: ${map.firstKey()}");
      setState(() => _productIndex = map);
    });
  }

  void logFormChange(String d) {
    setState(() {
      _qrData = d;
      _foundProduct =
          _productIndex?[d.split(";").first.toString().trim().toUpperCase()];
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final hintColor = Theme.of(context).hintColor;

    return Padding(
      padding: .directional(top: 32, bottom: 64),
      child: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .spaceBetween,
        spacing: 64,
        children: [
          Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              Icon(Icons.arrow_right, size: 200, color: Colors.red.shade600),
              QrCodeGenerator(data: _qrData, size: 300),
              Icon(Icons.arrow_left, size: 200, color: Colors.blue.shade600),
            ],
          ),
          Column(
            spacing: 16,
            children: [
              Container(
                constraints: BoxConstraints(
                  maxWidth: 1200,
                  maxHeight: 200,
                  minWidth: 800,
                  minHeight: 100,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(
                      color: Colors.blue,
                      width: 5,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: _foundProduct == null
                      ? Column(
                        mainAxisSize: .min,
                        crossAxisAlignment: .start,
                        mainAxisAlignment: .center,
                        children: [
                          Text(
                              "Producto no encontrado.",
                              style: textTheme.headlineSmall,
                            ),
                        ],
                      )
                      : Column(
                        mainAxisSize: .min,
                          mainAxisAlignment: .center,
                          crossAxisAlignment: .start,
                          spacing: 8,
                          children: [
                            Text(
                              _foundProduct?.codigo ?? "Sin Codigo",
                              style: textTheme.headlineSmall?.copyWith(
                                fontWeight: .bold,
                              ),
                            ),
                            Text(
                              _foundProduct?.descripcion ?? "Sin Descripción",
                              style: textTheme.headlineSmall,
                            ),
                            Text(
                              _foundProduct?.nombre_proveedor ??
                                  "Sin proveedor.",
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: .bold,
                              ),
                            ),
                            Text(
                              "SKU ${_foundProduct?.sku_proveedor ?? "Sin SKU"}",
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                ),
              ),
              Form(
                child: Padding(
                  padding: .directional(start: 32),
                  child: SizedBox(
                    width: 700,
                    child: TextFormField(
                      onChanged: logFormChange,
                      textCapitalization: TextCapitalization.characters,
                      controller: _textController,
                      textAlign: .center,
                      style: textTheme.headlineMedium,
                      decoration: InputDecoration(
                        hintText: "DES1234;01/01/2027;ABCD1234",
                        hintStyle: textTheme.headlineSmall?.copyWith(
                          color: hintColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
