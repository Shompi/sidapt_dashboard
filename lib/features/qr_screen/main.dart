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

  @override
  void initState() {
    super.initState();
    _textController.text = _qrData;
  }

  void logFormChange(String d) {
    setState(() {
      _qrData = d;
    });
  }

  Product? searchProduct(String search) {

  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final hintColor = Theme.of(context).hintColor;

    return Padding(
      padding: .directional(top: 32, bottom: 32),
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
            spacing: 32,
            children: [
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
