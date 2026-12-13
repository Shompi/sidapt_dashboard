import 'package:material_ui/material_ui.dart';
import 'package:sidapt_etiquetas/features/picking_screen/main.dart';
import 'package:sidapt_etiquetas/features/qr_screen/main.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIDAPT Dashboard',

      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: Colors.lightBlue,
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _drawerSelectedIndex = 0;
  String? _appBarTitle;

  static const DrawerHeader sidaptDrawerHeader = DrawerHeader(
    padding: .all(0),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.blueAccent)),
    ),
    child: Row(
      spacing: 32,
      mainAxisAlignment: .center,
      children: [
        SizedBox(
          height: 80,
          child: Image(image: AssetImage("./lib/images/logo.png")),
        ),
        Text(
          "Menú",
          textAlign: .center,
          style: TextStyle(fontWeight: .bold, fontSize: 32),
        ),
      ],
    ),
  );

  void _updateDrawerSelectedIndex(int index, String appBarTitle) {
    setState(() {
      _drawerSelectedIndex = index;
      _appBarTitle = appBarTitle;
    });

    Navigator.pop(context);
  }

  static const List<CustomDrawerItem> _drawerItems = <CustomDrawerItem>[
    CustomDrawerItem(title: "Generador de QR", icon: Icons.qr_code, screen: MyCustomFormWithQr()),
    CustomDrawerItem(title: "Revisión de Picking", icon: Icons.list_alt, screen: PickingScreen()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(
          _appBarTitle ?? "Dashboard",
          style: TextStyle(fontWeight: .bold),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            sidaptDrawerHeader,
            for (int i = 0; i < _drawerItems.length; i++)
              ListTile(
                leading: Icon(_drawerItems[i].icon),
                title: Text(
                  _drawerItems[i].title,
                  textAlign: .start,
                  style: TextStyle(fontSize: 20, fontWeight: .bold),
                ),
                onTap: () =>
                    _updateDrawerSelectedIndex(i, _drawerItems[i].title),
              ),
          ],
        ),
      ),
      body: Center(child: _drawerItems[_drawerSelectedIndex].screen),
    );
  }
}

class CustomDrawerItem {
  const new({required this.title, required this.icon, required this.screen});

  final String title;
  final IconData icon;
  final Widget screen;
}
