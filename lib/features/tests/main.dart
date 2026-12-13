import 'package:material_ui/material_ui.dart';

class TestScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: BoxConstraints(maxHeight: 600, maxWidth: 600),
        decoration: BoxDecoration(
          color: Colors.black,
          border: Border(
            left: BorderSide(
              color: Theme.of(context).colorScheme.inversePrimary,
              width: 10,
            ),
          ),
        ),
        alignment: .topStart,
        clipBehavior: Clip.hardEdge,
        padding: EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: .spaceEvenly,
          children: [
            Icon(Icons.cloud, size: 128),
            Icon(Icons.ac_unit, size: 128),
            Icon(Icons.sunny, size: 128),
          ],
        ),
      ),
    );
  }
}
