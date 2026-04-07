import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'მრავალგვერდიანი აპი',

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ეს გვიჩვენებს რომელ გვერდზე ვართ
  int _currentIndex = 0;

  // გვერდების სია
  final List<Widget> _pages = [
    PageWidget(title: 'მთავარი გვერდი', color: Colors.amber),
    PageWidget(title: 'პროფილი', color: Colors.greenAccent),
    PageWidget(title: 'პარამეტრები', color: Colors.lightBlueAccent),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.settings),
        title: Text('მრავალგვერდიანი აპი'),
      ),
      body: _pages[_currentIndex], // აქ ხდება გვერდის ჩვენება
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // გვერდის შეცვლა
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'მთავარი'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'პროფილი'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'პარამეტრები'),
        ],

      ),
    );
  }
}

// თითოეული გვერდის ვიჯეტი
class PageWidget extends StatelessWidget {
  final String title;
  final Color color;

  const PageWidget({super.key, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: Center(
        child: Text(
          title,
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold,color: Colors.deepPurple),
        ),
      ),
    );
  }
}
