import 'package:material_ui/material_ui.dart';
import 'package:sidapt_dashboard/features/picking_screen/main.dart';
import 'package:sidapt_dashboard/features/qr_screen/main.dart';
import 'package:sidapt_dashboard/features/tests/main.dart';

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
          seedColor: Colors.blue,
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

  final List<CustomDrawerItem> _drawerItems = <CustomDrawerItem>[
    CustomDrawerItem(
      title: "Generador de QR",
      icon: Icons.qr_code,
      screen: MyCustomFormWithQr(),
    ),
    CustomDrawerItem(
      title: "Revisión de Picking",
      icon: Icons.list_alt,
      screen: PickingScreen(),
    ),
    CustomDrawerItem(
      title: "Pruebas",
      icon: Icons.emoji_objects_outlined,
      screen: TestScreen(),
    ),
  ];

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
        Text("Menú", textAlign: .center),
      ],
    ),
  );

  void _updateDrawerSelectedIndex(int index, String appBarTitle) {
    setState(() {
      _drawerSelectedIndex = index;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(
          _drawerItems[_drawerSelectedIndex].title,
          style: TextStyle(fontWeight: .bold),
        ),
      ),
      drawer: Drawer(
        child: Column(
          mainAxisSize: .min,
          children: [
            Expanded(
              child: ListView(
                children: [
                  sidaptDrawerHeader,
                  for (int i = 0; i < _drawerItems.length; i++)
                    ListTile(
                      selected: i == _drawerSelectedIndex,
                      leading: Icon(_drawerItems[i].icon),
                      title: Text(_drawerItems[i].title, textAlign: .start),
                      onTap: () =>
                          _updateDrawerSelectedIndex(i, _drawerItems[i].title),
                    ),
                ],
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(8, 0, 8, 32),
                child: Text("Copyright Shompiflen 2026", style: textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                  
                )),
              ),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _drawerSelectedIndex,
        children: _drawerItems.map((item) => item.screen).toList(),
      ),
    );
  }
}

class CustomDrawerItem {
  const CustomDrawerItem({
    required this.title,
    required this.icon,
    required this.screen,
  });

  final String title;
  final IconData icon;
  final Widget screen;
}
