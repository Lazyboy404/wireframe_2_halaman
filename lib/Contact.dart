import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("GEARKI"),
        backgroundColor: Colors.grey,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(13),
        child: Column(
          children: [
            const SizedBox(height: 5),

            const Text(
              "CONTACT",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const Divider(),

            const SizedBox(height: 5),

            // 🔥 BUTTON NAVIGASI
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                customButton("HOME", context),
                customButton("CATALOG", context),
                customButton("GALLERY", context),
              ],
            ),

            const SizedBox(height: 15),

            // Input
            customField(Icons.person, "Nama"),
            customField(Icons.email, "Email"),
            customField(Icons.phone, "No HP"),

            const SizedBox(height: 5),

            // Deskripsi
            Container(
              height: 120,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Align(
                alignment: Alignment.topLeft,
                child: Text("Deskripsi..."),
              ),
            ),

            const SizedBox(height: 15),

            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Kirim"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customButton(String text, BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[300],
        foregroundColor: Colors.black,
        side: const BorderSide(color: Colors.blue),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: () {
        if (text == "HOME") {
          Navigator.pop(context); // 🔥 balik ke Home
        }
      },
      child: Text(text),
    );
  }

  // 🔹 INPUT FIELD
  Widget customField(IconData icon, String hint) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
