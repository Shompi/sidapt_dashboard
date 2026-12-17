import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sidapt_dashboard/features/picking_screen/api_helper.dart';
import 'package:sidapt_dashboard/features/picking_screen/picking_error_form.dart';

class PickingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<PickingScreen> createState() => _PickingScreenState();
}

class _PickingScreenState extends State<PickingScreen> {
  bool _loading = false;
  String? _error;
  List<ApiPicking>? _items;

  final List<Color> _tileColors = [
    const Color.fromARGB(25, 33, 150, 243),
    // const Color.fromARGB(25, 244, 67, 54),
    const Color.fromARGB(25, 76, 175, 80),
  ];

  final List<Color> _tileBorderColors = [Colors.blue, /* Colors.red, */ Colors.green];

  final ScrollController _pickingInfoScrollController = ScrollController();
  final TextEditingController _pickingSearchTextController =
      TextEditingController();

  Future<void> _getPickingInformation(String picking) async {
    final int? pickingId = int.tryParse(picking);

    if (pickingId == null) {
      setState(
        () => _error = "Error al intentar convertir el número de picking.",
      );
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await SidaptApi.getListaDePicking(pickingId);

      if (!mounted) return;

      setState(() {
        _items = result;
        _error = result == null
            ? "No se pudo cargar los datos del picking $pickingId"
            : null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = "Error de conexión $e");
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _pickingInfoScrollController.dispose();
    _pickingSearchTextController.dispose();
    super.dispose();
  }

  Widget _buildBody(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final hintColor = Theme.of(context).hintColor;

    if (_loading) return const Center(child: CircularProgressIndicator());

    if (_error != null) {
      return Center(
        child: Text(
          _error!,
          style: textTheme.displayLarge?.copyWith(color: colors.error),
        ),
      );
    }

    if (_items == null) {
      return Center(
        child: Text(
          "Comienza buscando un Picking...",
          style: textTheme.displayLarge?.copyWith(color: hintColor),
        ),
      );
    }

    if (_items!.isEmpty) {
      return Center(
        child: Text(
          "La API no devolvió resultados.",
          style: textTheme.displayMedium?.copyWith(color: hintColor),
        ),
      );
    }

    return Scrollbar(
      controller: _pickingInfoScrollController,
      child: ListView.builder(
        padding: EdgeInsets.only(right: 16),
        controller: _pickingInfoScrollController,
        itemCount: _items!.length,
        /*separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsets.all(8.0),
          child: Divider(color: Colors.blueGrey),
        ), */
        itemBuilder: (context, i) {
          final item = _items![i];

          return Row(
            children: [
              Expanded(
                child: Card(
                  borderOnForeground: true,
                  clipBehavior: .hardEdge,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.0),
                      bottomRight: Radius.circular(20.0),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color:
                              _tileBorderColors[i % _tileBorderColors.length],
                          width: 5,
                        ),
                      ),
                    ),
                    child: ListTile(
                      contentPadding: .symmetric(horizontal: 24, vertical: 8),
                      tileColor: _tileColors[i % _tileColors.length],
                      title: Row(
                        mainAxisAlignment: .start,
                        spacing: 8,
                        children: [
                          SizedBox(
                            width: 30,
                            child: Text(
                              (i + 1).toString(),
                              textAlign: .justify,
                              style: textTheme.titleLarge,
                            ),
                          ),
                          SizedBox(
                            width: 125,
                            child: Text(
                              item.codigo,
                              textAlign: .start,
                              style: textTheme.titleLarge?.copyWith(
                                color: colors.onSurfaceVariant,
                                fontWeight: .bold,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Text(
                              item.descripcion,
                              style: textTheme.titleLarge,
                            ),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: .min,
                        mainAxisAlignment: .spaceBetween,
                        spacing: 12,
                        children: [
                          Text(
                            "P: ${item.pickeado}",
                            style: textTheme.bodyLarge?.copyWith(
                              fontWeight: .bold,
                            ),
                          ),
                          VerticalDivider(),
                          Text(
                            "T: ${item.cantidadTotal}",
                            style: textTheme.bodyLarge?.copyWith(
                              fontWeight: .bold,
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (a) => PickingErrorForm(
                            code: item.codigo,
                            description: item.descripcion,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final hintColor = Theme.of(context).hintColor;
    final primaryTextColor = Theme.of(context).colorScheme.onPrimaryContainer;

    return Center(
      child: Padding(
        padding: const EdgeInsets.only(
          bottom: 16,
          top: 48,
          left: 50,
          right: 50,
        ),
        child: Column(
          spacing: 32,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: .start,
              children: [
                Row(
                  spacing: 20,
                  children: [
                    Icon(Icons.search, size: 32),
                    SizedBox(
                      width: 250,
                      child: TextField(
                        controller: _pickingSearchTextController,
                        maxLength: 10,
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: .bold,
                          fontSize: 24,
                        ),
                        onSubmitted: (value) => _getPickingInformation(value),
                        keyboardType: .numberWithOptions(
                          decimal: false,
                          password: false,
                          signed: false,
                        ),
                        decoration: InputDecoration(
                          hintText: "N° de Picking",
                          hintStyle: textTheme.bodyLarge?.copyWith(
                            fontWeight: .bold,
                            color: hintColor,
                          ),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (_items?[0].cliente != null)
              Row(
                children: [
                  Column(
                    children: [
                      Align(
                        alignment: .centerLeft,
                        child: Text(
                          _items![0].cliente,
                          textAlign: .start,
                          style: textTheme.displaySmall,
                        ),
                      ),
                      Align(
                        alignment: .centerLeft,
                        child: SelectableText(
                          _items![0].oc,
                          textAlign: .start,
                          style: textTheme.headlineSmall?.copyWith(
                            color: hintColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Column(
                    children: [
                      if (_items != null)
                        Text(
                          _items?[0].responsable ?? "",
                          style: textTheme.displayMedium?.copyWith(
                            fontWeight: .bold,
                          ),
                        ),
                      SelectableText(
                        _items?[0].listaPicking.toString() ?? "-",
                        style: textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ],
              ),
            const SizedBox(height: 16),
            Expanded(child: _buildBody(context)),
          ],
        ),
      ),
    );
  }
}
