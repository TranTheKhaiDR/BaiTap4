import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../controllers/crud_services.dart';
import 'add_contact_page.dart';
import 'update_contact.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final CrudServices crud = CrudServices();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Contacts",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        leading: const Icon(Icons.menu, color: Colors.black),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF9E8E2),
        child: const Icon(Icons.person_add_alt_1, color: Colors.brown),
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => AddContactPage())),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: crud.getContacts(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                var contacts = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    var contact = contacts[index];
                    // Ép kiểu data sang Map để kiểm tra field an toàn
                    Map<String, dynamic> data =
                        contact.data() as Map<String, dynamic>;

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFFF9E8E2),
                        child: Text(
                          data['name'] != null && data['name'].isNotEmpty
                              ? data['name'][0].toUpperCase()
                              : "?",
                          style: const TextStyle(color: Colors.brown),
                        ),
                      ),
                      title: Text(data['name'] ?? "No Name",
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(data['phone'] ?? "No Phone"),
                      trailing: const Icon(Icons.phone_outlined),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => UpdateContactPage(
                              id: contact.id,
                              name: data['name'] ?? "",
                              phone: data['phone'] ?? "",
                              // Xử lý an toàn: Nếu thiếu field email thì trả về chuỗi rỗng
                              email: data.containsKey('email')
                                  ? data['email']
                                  : "",
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}