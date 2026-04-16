import 'package:flutter/material.dart';
import 'package:telphone_app/info_contact.dart';

void main() {
  runApp(const MyApp());
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'My Alarm', home: MyHomePage());
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
            onPressed: () {

            }),
            IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () {
                
              },
            ),
          ],
        ),

        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Text(
                  "Recents",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        "All",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 3),
                      Container(height: 3, width: 30, color: Colors.green),
                    ],
                  ),
                  SizedBox(width: 100),
                  Text("Missed Calls"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(
                      Icons.phone_callback_rounded,
                      color: Colors.grey,
                    ),
                    title: Text("Nomor ke-${index + 1}"),
                    subtitle: Row(
                      children: [
                        Icon(Icons.sim_card, size: 15, color: Colors.grey),
                        Text("Indosat", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("08 : 30", style: TextStyle(color: Colors.grey)),
                        SizedBox(width: 5),
                        // Icon(Icons.info_outline),
                        IconButton(
                          icon: Icon(Icons.info_outline),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => InfoContact(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.white,
          child: Icon(Icons.dialpad, color: Colors.greenAccent),
          onPressed: () {},
        ),
      ),
    );
  }
}
