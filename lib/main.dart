import 'package:flutter/material.dart';
import 'home_page.dart';
import 'product_page.dart';
import 'developer_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Student App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const MainScaffold(pageIndex: 0),
        '/home': (context) => const MainScaffold(pageIndex: 0),
        '/products': (context) => const MainScaffold(pageIndex: 1),
        '/developer': (context) => const MainScaffold(pageIndex: 2),
      },
    );
  }
}

// --- MainScaffold: ຈັດການ AppBar, Drawer, ແລະ ໜ້າປ່ຽນ ---

class MainScaffold extends StatefulWidget {
  final int pageIndex;
  const MainScaffold({super.key, required this.pageIndex});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  late int _selectedIndex;

  // ລາຍການ Widgets ຂອງແຕ່ລະໜ້າ
  final List<Widget> _pages = [
    const HomePageContent(),
    const ProductPage(),
    const DeveloperPage(),
  ];

  // ລາຍການຊື່ໜ້າສຳລັບ AppBar
  final List<String> _pageTitles = [
    'ໜ້າຫຼັກ (Home)',
    'ລາຍການສິນຄ້າ (Product)',
    'ຂໍ້ມູນຜູ້ພັດທະນາ (Developer)',
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.pageIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context);

    // ນຳທາງໄປຫາ route ໃໝ່
    final newRoute = index == 0
        ? '/'
        : index == 1
        ? '/products'
        : '/developer';
    Navigator.of(context).pushReplacementNamed(newRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _pageTitles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: ເພີ່ມຟັງຊັນ Search
            },
          ),
        ],
      ),
      // Drawer ທີ່ສາມາດກົດໄປທຸກໜ້າ
      drawer: AppDrawer(
        onTap: _onItemTapped,
        selectedIndex: _selectedIndex,
        pageTitles: _pageTitles,
      ),
      body: _pages[_selectedIndex],

      // BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'ຫຼັກ'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'ສິນຄ້າ',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Dev'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          _onItemTapped(index);
        },
      ),
    );
  }
}

// --- Widget: AppDrawer (Drawer) ---

class AppDrawer extends StatelessWidget {
  final Function(int) onTap;
  final int selectedIndex;
  final List<String> pageTitles;

  const AppDrawer({
    super.key,
    required this.onTap,
    required this.selectedIndex,
    required this.pageTitles,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          // ໃຊ້ DrawerHeader ພ້ອມ LinearGradient (ຄະແນນພິເສດ)
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal, Colors.tealAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Student App Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'ຍິນດີຕ້ອນຮັບ, ນັກພັດທະນາ!',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // ລາຍການນຳທາງ
          _buildDrawerItem(
            icon: Icons.home,
            title: pageTitles[0],
            index: 0,
            isSelected: selectedIndex == 0,
            onTap: onTap,
          ),
          _buildDrawerItem(
            icon: Icons.shopping_bag,
            title: pageTitles[1],
            index: 1,
            isSelected: selectedIndex == 1,
            onTap: onTap,
          ),
          _buildDrawerItem(
            icon: Icons.person_pin,
            title: pageTitles[2],
            index: 2,
            isSelected: selectedIndex == 2,
            onTap: onTap,
          ),

          const Divider(),

          AboutListTile(
            icon: const Icon(Icons.info_outline, color: Colors.grey),
            applicationName: 'Flutter Student App',
            applicationVersion: '1.0.1',
            applicationLegalese: '© 2025 Student Developer',
            child: const Text('ກ່ຽວກັບແອັບ'),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required int index,
    required bool isSelected,
    required Function(int) onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: isSelected ? Colors.teal : Colors.grey[700]),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.teal : Colors.black87,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Colors.teal.withOpacity(0.1),
      onTap: () => onTap(index),
    );
  }
}
