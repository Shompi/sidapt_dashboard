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

  final double _hintsFontSize = 18;
  final double _formFontSize = 24;

  void _submitPickingError() {
    if (_selectedErrorType == null) {
      return log("Selected option in Dropdown $_selectedErrorType");
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.black,
      shadowColor: Colors.blue,
      elevation: 10,
      constraints: BoxConstraints(
        minHeight: 800,
        maxHeight: 1000,
      ),
      title: Text(
        "${widget.code} - ${widget.description}",
        textAlign: .center,
        style: TextStyle(fontWeight: .bold),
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
                    Icon(Icons.list, size: 24, color: Colors.grey,),
                    Text(
                      "Selecciona el tipo de error",
                      style: TextStyle(fontSize: _hintsFontSize),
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
                        style: TextStyle(fontSize: _formFontSize),
                        decoration: InputDecoration(
                          hint: Text(
                            "Cantidad...",
                            style: TextStyle(
                              fontSize: _hintsFontSize,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        maxLength: 10,
                      ),
                    ],
                  ),
                ),
              SizedBox(
                width: 800,
                child: TextField(
                  textAlign: .start,
                  maxLength: 128,
                  minLines: 1,
                  maxLines: 3,
                  style: TextStyle(fontSize: _formFontSize),
                  decoration: InputDecoration(
                    hint: Text(
                      "Comentario Adicional",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: _hintsFontSize,
                      ),
                    ),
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
                    style: TextStyle(
                      fontWeight: .bold,
                      fontSize: _formFontSize,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
      backgroundColor: Colors.blueGrey.shade800,
    );
  }
}
