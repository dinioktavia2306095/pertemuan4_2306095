import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MyApp(name: "Informatika",year: 2026),
  ));
}

class MyApp extends StatelessWidget {
  final String name;
  final int year;

  MyApp({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 33, 198),
        title: Text("Pertemuan 4"),
      ),
      body: NumberScreens(
      ),
    );
  }
}

class NumberScreens extends StatefulWidget {

  @override
  _NumberScreensState createState() => _NumberScreensState();
}

class _NumberScreensState extends State<NumberScreens> {
  String name = 'produk 1';
  String foto = 'https://picsum.photos/id/6/367/267';
  int qyt = 0;
  int unitPrice = 10000;
  int get totalPrice => unitPrice * qyt;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        children: [
          Card(
            child: Padding(padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  flex: 20,
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                      Image.network(
                        foto,
                        height: 100,
                        width: 100,
                      ),
                      Text('$totalPrice'),
                    ],
                  )
                ),
                Expanded(
                  flex: 6,
                  child: Row(
                    children: [
                      Text(qyt.toString()),
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            if (qyt > 0) {
                              qyt--;
                            }
                          });
                        },
                      ),
                        IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            qyt++;
                          });
                        },
                      )
                    ],
                  ),
                )
              ],
            ),
          )
          )
        ],
      )
    );
  }
}
