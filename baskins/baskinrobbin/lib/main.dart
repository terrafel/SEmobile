import 'package:flutter/material.dart';

void main() {
  runApp(BaskinRobbinsApp());
}

class BaskinRobbinsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Baskin n\' Robbins Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink),
      home: MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    MenuPage(),
    OffersPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.icecream),
            label: 'menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer),
            label: 'offers',
          ),
        ],
      ),
    );
  }
}

// ================= MENU PAGE ==================
class MenuPage extends StatelessWidget {
  final List<Map<String, String>> menuItems = [
    {'name': 'vanilla ice cream', 'emoji': '🍦'},
    {'name': 'chocolate fudge', 'emoji': '🍫'},
    {'name': 'strawberry sundae', 'emoji': '🍓'},
    {'name': 'mint choco chip', 'emoji': '🌿'},
    {'name': 'cookies n cream', 'emoji': '🍪'},
    {'name': 'rainbow sherbet', 'emoji': '🌈'},
  ];
  void _showDialog(BuildContext context, String itemName) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('you selected'),
        content: Text(itemName),
        actions: [
          TextButton(
            child: Text('close'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🍧 baskin n\' robbins menu'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'halo') {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text('about app'),
                    content: Text('tugas demo mobile pak zaki hehe :D'),
                    actions: [
                      TextButton(
                        child: Text('close'),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                );
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'halo', child: Text('halo')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(
              'best sellers',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              // Full screen grid
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1,
                children: menuItems.map((item) {
                  return GestureDetector(
                    onTap: () => _showDialog(context, item['name']!),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.pink[50],
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.pink, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.withOpacity(0.2),
                            blurRadius: 4,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(item['emoji']!, style: TextStyle(fontSize: 40)),
                          SizedBox(height: 8),
                          Text(
                            item['name']!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= OFFERS PAGE ==================
class OffersPage extends StatelessWidget {
  final List<Map<String, String>> offers = [
    {
      'title': '🍨 buy 1 get 1 free',
      'desc': 'every friday at all outlets!',
    },
    {
      'title': '🎂 birthday treat',
      'desc': 'free ice cream for members!',
    },
    {
      'title': '☕ coffee combo',
      'desc': 'ice cream + coffee only Rp5Ok!',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('🎁 special offers')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: offers.map((offer) {
            return Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 12),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.pink[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.pink, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.2),
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    offer['title']!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    offer['desc']!,
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
