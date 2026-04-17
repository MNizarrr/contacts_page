import 'package:flutter/material.dart';

class InfoContact extends StatelessWidget {
  const InfoContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Info"),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ====== BAGIAN ATAS (AVATAR + INFO) ======
          Center(
            child: Column(
              children: [
                const SizedBox(height: 30),

                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.orangeAccent,
                  child: Icon(
                    Icons.person,
                    size: 60,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "0812-3456-7890",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Panggilan Masuk",
                  style: TextStyle(color: Colors.green),
                ),

                const SizedBox(height: 5),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.business, size: 16, color: Colors.grey),
                    SizedBox(width: 5),
                    Text("Indonesia", style: TextStyle(color: Colors.grey)),
                    Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),

          // ====== NOMOR + AKSI ======
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("0812-3456-7890"),
                    Text("Phone", style: TextStyle(color: Colors.grey)),
                  ],
                ),

                Row(
                  children: const [
                    Icon(Icons.call, color: Colors.grey),
                    SizedBox(width: 15),
                    Icon(Icons.chat, color: Colors.grey),
                    SizedBox(width: 15),
                    Icon(Icons.videocam, color: Colors.grey),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ====== MENU LIST ======
          ListTile(
            title: const Text("WhatsApp"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),

          ListTile(
            title: const Text("Meet"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),

          ListTile(
            title: const Text("Call Recordings"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),

          ListTile(
            title: const Text("Create New Contact"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}