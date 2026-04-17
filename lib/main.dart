import 'package:flutter/material.dart';
import "info_contact.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fake Telephone',
      debugShowCheckedModeBanner: false,
      home: const RecentsPage(),
    );
  }
}

class RecentsPage extends StatefulWidget {
  const RecentsPage({super.key});

  @override
  State<RecentsPage> createState() => _RecentsPageState();
}

class _RecentsPageState extends State<RecentsPage> {
  final List<String> allNames = [
    'Nomor ke-1',
    'Nomor ke-2',
    'Nomor ke-3',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFFEF7FF),
          title: const Text(
            'Recents',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: IconButton(
                  onPressed: () {}, icon: const Icon(Icons.settings_outlined)),
            ),
          ],
          bottom: const TabBar(
            indicatorColor: Colors.green,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.black45,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Missed Calls'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            CallList(isMissed: false),
            CallList(isMissed: true),
          ],
        ),
        floatingActionButton: _buildFAB(),
      ),
    );
  }

  Widget CallList({required bool isMissed}) {
    final List<String> missedNames = [
      'Nomor ke-3',
    ];

    final List<String> names = isMissed ? missedNames : allNames;

    return ListView.builder(
      itemCount: names.length,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      itemBuilder: (context, index) {
        return _CallTile(name: names[index], isMissed: isMissed);
      },
    );
  }

  Widget _buildFAB() {
    return Container(
      margin: const EdgeInsets.only(bottom: 10, right: 5),
      child: Material(
        elevation: 12,
        shadowColor: Colors.black12,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              setState(() {
                allNames.insert(0, 'Nomor ke-${allNames.length + 1}');
              });
            },
            child: const Center(
              child: Icon(
                Icons.add,
                color: Color(0xFF4EEB9E),
                size: 30,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CallTile extends StatelessWidget {
  final String name;
  final bool isMissed;
  const _CallTile({required this.name, this.isMissed = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Row(
        children: [
          Icon(
            isMissed ? Icons.phone_missed_rounded : Icons.call_received_rounded,
            color: isMissed ? Colors.red : Colors.black26,
            size: 24,
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w500,
                    color: isMissed ? Colors.red : Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: const [
                    Icon(Icons.sim_card_rounded, size: 14, color: Colors.black26),
                    SizedBox(width: 4),
                    Text(
                      'Indosat',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black26,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              const Text(
                '08:30',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black26,
                ),
              ),
              const SizedBox(width: 15),
              Container(
                padding: const EdgeInsets.all(0.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black12, width: 1.5),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const InfoContact()),
                    );
                  },
                  icon: const Icon(
                    Icons.info_outline_rounded,
                    size: 20,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}