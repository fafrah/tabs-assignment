import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(length: 4, child: TabsNonScrollableDemo()),
    );
  }
}

class TabsNonScrollableDemo extends StatefulWidget {
  @override
  _TabsNonScrollableDemoState createState() => _TabsNonScrollableDemoState();
}

class _TabsNonScrollableDemoState extends State<TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [for (final tab in tabs) Tab(text: tab)],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Text('Bottom App Bar', textAlign: TextAlign.center),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Container(
            color: Colors.red[100],
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Alert'),
                      content: Text('Hello! from Tab 1'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                child: Text('Show the Alert'),
              ),
            ),
          ),
          Container(
            color: Colors.blue[100],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    'https://via.placeholder.com/150',
                    width: 150,
                    height: 150,
                  ),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'Enter text here',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: Colors.pink[100],
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Button pressed in Tab 3')),
                  );
                },
                child: Text('Click me'),
              ),
            ),
          ),
          Container(
            color: Colors.purple[100],
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                Card(child: ListTile(title: Text('Item 1'))),
                Card(child: ListTile(title: Text('Item 2'))),
                Card(child: ListTile(title: Text('Item 3'))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
