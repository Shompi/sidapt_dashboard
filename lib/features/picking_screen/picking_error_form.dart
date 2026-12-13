import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:developer';

enum PickingErrorEnum(final int value, final String description) {
  cantidad(0, "Error de Cantidad"),
  producto(1, "Producto Equivocado"),
  porVencer(2, "Producto con fecha muy cercana a vencer"),
  vencido(3, "Producto que ya caducó"),
  malEstado(4, "Producto en mal estado / visiblemente roto"),
  pickingDesordenado(5, "El picking en general está muy desordenado"),
}

enum RadioGroupPickingErrorValues(final int value) {
  faltan(0),
  sobran(1),
}

class PickingErrorForm extends StatefulWidget {
  const PickingErrorForm({
    super.key,
    required this.code,
    required this.description,
  });

  final String code;
  final String description;

  @override
  State<PickingErrorForm> createState() => _PickingErrorFormState();
}

class _PickingErrorFormState extends State<PickingErrorForm> {
  PickingErrorEnum? _selectedErrorType;
  RadioGroupPickingErrorValues? _selectedQuantityErrorType;


  void _submitPickingError() {
    if (_selectedErrorType == null) {
      return log("Selected option in Dropdown $_selectedErrorType");
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      shadowColor: Colors.blue,
      elevation: 10,
      constraints: BoxConstraints(
        minHeight: 800,
        maxHeight: 1000,
        minWidth: 500,
        maxWidth: 800,
      ),
      title: Text(
        "${widget.code} - ${widget.description}",
        textAlign: .center,
      ),
      content: Form(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 64),
          child: Column(
            spacing: 64,
            children: [
              DropdownButtonFormField<PickingErrorEnum>(
                enabled: true,
                hint: Row(
                  mainAxisAlignment: .center,
                  spacing: 16,
                  children: [
                    Icon(Icons.list, size: 24),
                    Text(
                      "Selecciona el tipo de error",
                    ),
                  ],
                ),
                items: PickingErrorEnum.values
                    .map(
                      (item) => DropdownMenuItem<PickingErrorEnum>(
                        value: item,
                        child: Text(item.description),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() {
                  _selectedErrorType = value;
                }),
              ),
              if (_selectedErrorType == PickingErrorEnum.cantidad)
                RadioGroup<RadioGroupPickingErrorValues>(
                  groupValue: _selectedQuantityErrorType,
                  onChanged: (value) {
                    setState(() {
                      _selectedQuantityErrorType = value;
                    });
                  },
                  child: Column(
                    spacing: 32,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile<RadioGroupPickingErrorValues>(
                              title: Text("Faltan"),
                              value: RadioGroupPickingErrorValues.faltan,
                            ),
                          ),
                          Expanded(
                            child: RadioListTile(
                              title: Text("Sobran"),
                              value: RadioGroupPickingErrorValues.sobran,
                            ),
                          ),
                        ],
                      ),
                      TextField(
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        keyboardType: .numberWithOptions(
                          decimal: false,
                          password: false,
                          signed: false,
                        ),
                        decoration: InputDecoration(
                          hint: Text(
                            "Cantidad...",
                          ),
                        ),
                        maxLength: 10,
                      ),
                    ],
                  ),
                ),
              TextField(
                textAlign: .start,
                maxLength: 128,
                minLines: 1,
                maxLines: 3,
                decoration: InputDecoration(
                  hint: Text(
                    "Comentario Adicional",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        Center(
          child: FilledButton(
            onPressed: () => _submitPickingError(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                spacing: 16,
                mainAxisAlignment: .center,
                mainAxisSize: .min,
                children: [
                  Icon(Icons.file_upload_sharp, size: 32),
                  Text(
                    "Enviar",
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
