import 'package:flutter/material.dart';
import 'package:book_tracker/page2.dart';
import 'package:book_tracker/page1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _showCat = false;
  bool _reveal = false;
  bool _reveal2 = false;
  bool _reveal3= false;
  bool _reveal4= false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      appBar: AppBar(
        title: const Text("Welcome to book tracker!"),
        backgroundColor: const Color(0xFFD86D92),
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFFD86D92),
        child: Column(
          children: [
            const DrawerHeader(
              child: Icon(Icons.favorite, size: 50),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text("B O O K  L I S T"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Booklist()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.data_array),
              title: const Text("I N S E R T  I N F O"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const InsertBookPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 300,
                  height: 300,
                  color: const Color(0xFFE62CA9).withOpacity(0.5),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _showCat = !_showCat;
                    });
                  },
                  child: Container(
                    height: 200,
                    width: 200,
                    color: Colors.white,
                    child: _showCat
                        ? Image.network(
                            "https://media.giphy.com/media/v1.Y2lkPWVjZjA1ZTQ3aXg3MjlrYXA0eXdtcGx4MTZ4OHo5cGMxNDdwbmZveWwyZ2dqNXVidiZlcD12MV9naWZzX3JlbGF0ZWQmY3Q9Zw/4MXDXhmc7aHMk/giphy.gif",
                            fit: BoxFit.cover,
                          )
                        : const Center(
                            child: Text(
                              "You ready?\nTap me!",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.italic),
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Tilt Left
              Transform.rotate(
                angle: -0.7, // Rotation in radians
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      color: Colors.blueAccent,
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _reveal = !_reveal;
                        });
                      },
                      child: Container(
                        width: 110,
                        height: 110,
                        color: Colors.white,
                        child: _reveal
                            ? Image.network(
                                "https://media.giphy.com/media/v1.Y2lkPWVjZjA1ZTQ3aXg3MjlrYXA0eXdtcGx4MTZ4OHo5cGMxNDdwbmZveWwyZ2dqNXVidiZlcD12MV9naWZzX3JlbGF0ZWQmY3Q9Zw/4MXDXhmc7aHMk/giphy.gif",
                                fit: BoxFit.cover,
                              )
                            : const Center(
                                child: Text(
                                  "tap me!",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xDC39AEFF),
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              // Tilt Right
              Transform.rotate(
                angle: 0.7,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      color: Colors.blue,
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _reveal2 = !_reveal2;
                        });
                      },
                      child: Container(
                        width: 110,
                        height: 110,
                        color: Colors.white,
                        child: _reveal2
                            ? Image.network(
                                "https://media.giphy.com/media/v1.Y2lkPWVjZjA1ZTQ3aXg3MjlrYXA0eXdtcGx4MTZ4OHo5cGMxNDdwbmZveWwyZ2dqNXVidiZlcD12MV9naWZzX3JlbGF0ZWQmY3Q9Zw/4MXDXhmc7aHMk/giphy.gif",
                                fit: BoxFit.cover,
                              )
                            : const Center(
                                child: Text(
                                  "tap me!",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xDC39AEFF),
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 20),
      ],
          ),
          const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Transform.rotate(
                  angle: -0.7, // Rotation in radians
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        color: Colors.greenAccent,
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _reveal3 = !_reveal3;
                          });
                        },
                        child: Container(
                          width: 110,
                          height: 110,
                          color: Colors.white,
                          child: _reveal3
                              ? Image.network(
                            "https://media.giphy.com/media/v1.Y2lkPWVjZjA1ZTQ3aXg3MjlrYXA0eXdtcGx4MTZ4OHo5cGMxNDdwbmZveWwyZ2dqNXVidiZlcD12MV9naWZzX3JlbGF0ZWQmY3Q9Zw/4MXDXhmc7aHMk/giphy.gif",
                            fit: BoxFit.cover,
                          )
                              : const Center(
                            child: Text(
                              "tap me!",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xDC39AEFF),
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Tilt Right
                Transform.rotate(
                  angle: 0.7,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        color: Colors.greenAccent,
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _reveal4 = !_reveal4;
                          });
                        },
                        child: Container(
                          width: 110,
                          height: 110,
                          color: Colors.white,
                          child: _reveal4
                              ? Image.network(
                            "https://media.giphy.com/media/v1.Y2lkPWVjZjA1ZTQ3aXg3MjlrYXA0eXdtcGx4MTZ4OHo5cGMxNDdwbmZveWwyZ2dqNXVidiZlcD12MV9naWZzX3JlbGF0ZWQmY3Q9Zw/4MXDXhmc7aHMk/giphy.gif",
                            fit: BoxFit.cover,
                          )
                              : const Center(
                            child: Text(
                              "tap me!",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xDC39AEFF),
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

        ],
      ),
    );
  }
}
