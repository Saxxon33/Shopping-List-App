import 'package:flutter/material.dart';
import 'package:shopping/widgets/top_app.dart';
import 'package:shopping/screens/home_screen.dart'; 
import 'package:shopping/screens/new_item.dart';
import 'package:shopping/screens/list_page.dart'; 

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = const [
    HomeScreen(),
    NewItem(),
    ListPage(),

  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[300],
      appBar: Top,
      body: Column(
        children: [
          Expanded(child: _widgetOptions.elementAt(_selectedIndex)),
          BottomNavigationBar(
            backgroundColor: Colors.blue[300],
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home, color: Colors.blue[900]),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                  icon: Icon(Icons.add_to_queue_rounded, color: Colors.blue[900]),
                  label: 'Item',
              ),
              BottomNavigationBarItem(
                  icon: Icon(Icons.list_alt_rounded, color: Colors.blue[900]),
                  label: 'List',
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
          ),
  
        ]
      )

      
    );


  }
}