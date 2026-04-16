import 'package:flutter/material.dart';

class InfoContact extends StatelessWidget {
  const InfoContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Info Contact")),

      body: Center(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.only(top: 50),
              child: CircleAvatar(
                radius: 50,

                backgroundColor: Colors.orangeAccent,
                child: Icon(
                  Icons.person_4_rounded,
                  size: 60,
                  color: Colors.white,
                ),
              ),
            ),

Expanded(
  child: ListView.builder()(

))
          ],
        ),
      ),
    );
  }
}
