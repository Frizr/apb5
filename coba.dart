import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      theme: ThemeData(primarySwatch: Colors.green),
      home: MyHomePage(title: 'APK 3'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Map<String, dynamic>> item = [
    {
      "title": "Native App",
      "platform": "Android, iOS",
      "lang": "Java, Kotlin, Swift, C#",
      "color": Colors.red,
    },
    {
      "title": "Hybrid App",
      "platform": "ReactJS, AIR, Web",
      "lang": "Javascript, Dart",
      "color": Colors.grey,
    },
  ];

  var titleInput = TextEditingController();
  var platformInput = TextEditingController();
  var langInput = TextEditingController();

  List<String> colors = ['Blue', 'Green', 'Yellow'];
  List<DropdownMenuItem<String>> dd_items = [];
  String? col_selected;

  @override
  void initState() {
    super.initState();
    for (String col in colors) {
      dd_items.add(DropdownMenuItem(value: col, child: Text(col)));
    }
  }

  void onTap(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Detail'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item[index]["title"],
                style: TextStyle(color: Colors.blue, fontSize: 20),
              ),
              Text(item[index]["platform"], style: TextStyle(fontSize: 16)),
              Text(item[index]["lang"], style: TextStyle(fontSize: 16)),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView.builder(
        itemCount: item.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: InkWell(
              onTap: () => onTap(index),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 15,
                      height: 50,
                      color: item[index]['color'],
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item[index]["title"],
                          style: TextStyle(color: Colors.blue, fontSize: 20),
                        ),
                        Text(
                          item[index]["platform"],
                          style: TextStyle(fontSize: 14),
                        ),
                        Text(
                          item[index]["lang"],
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return SimpleDialog(
                title: Text('Add New Tech'),
                contentPadding: EdgeInsets.all(16),
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Tech Name',
                      hintText: 'Tech Name',
                      contentPadding: EdgeInsets.symmetric(horizontal: 148),
                    ),
                    controller: titleInput,
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Platform',
                      hintText: 'Platform',
                      contentPadding: EdgeInsets.symmetric(horizontal: 148),
                    ),
                    controller: platformInput,
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Lang',
                      hintText: 'Lang',
                      contentPadding: EdgeInsets.symmetric(horizontal: 148),
                    ),
                    controller: langInput,
                  ),
                  SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    items: dd_items,
                    hint: Text('Pilih Warna'),
                    onChanged: (val) {
                      setState(() {
                        col_selected = val;
                      });
                    },
                  ),
                  SizedBox(height: 12),
                  ElevatedButton(
                    child: Text('Tambah'),
                    onPressed: () {
                      Color selectedColor = Colors.blue;
                      if (col_selected == 'Green') selectedColor = Colors.green;
                      if (col_selected == 'Yellow') {
                        selectedColor = Colors.yellow;
                      }

                      setState(() {
                        item.add({
                          'title': titleInput.text,
                          'platform': platformInput.text,
                          'lang': langInput.text,
                          'color': selectedColor,
                        });
                      });

                      titleInput.clear();
                      platformInput.clear();
                      langInput.clear();
                      col_selected = null;

                      Navigator.of(context).pop();
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Info'),
        ],
      ),
    );
  }
}
