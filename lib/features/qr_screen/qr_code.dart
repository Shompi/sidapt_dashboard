import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrCodeGenerator extends StatefulWidget {
  const QrCodeGenerator({super.key, required this._data, this._size});

  final String _data;
  final double? _size;

  @override
  State<QrCodeGenerator> createState() => _QrCodeGeneratorState();
}

class _QrCodeGeneratorState extends State<QrCodeGenerator> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget._size ?? 200.0,
      child: PrettyQrView.data(
        key: ValueKey(widget._data),
        data: widget._data,
        errorCorrectLevel: QrErrorCorrectLevel.H,
        decoration: const PrettyQrDecoration(
          background: Colors.white,
          quietZone: PrettyQrModulesQuietZone(4),
          image: PrettyQrDecorationImage(
            image: AssetImage("./lib/images/logo.png"),
          ),
          shape: PrettyQrSquaresSymbol(color: Colors.black),
        ),
      ),
    );
  }
}
