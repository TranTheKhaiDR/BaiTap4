import 'package:flutter/material.dart';
import '../controllers/crud_services.dart';

class UpdateContactPage extends StatelessWidget {
  final String id;
  final String name;
  final String phone;
  final String email; // Thêm biến email

  UpdateContactPage({
    super.key,
    required this.id,
    required this.name,
    required this.phone,
    required this.email, // Thêm tham số bắt buộc
  });

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController(text: name);
    TextEditingController phoneController = TextEditingController(text: phone);
    TextEditingController emailController = TextEditingController(text: email);

    return Scaffold(
      backgroundColor: const Color(0xFFFEF7F5),
      appBar: AppBar(
        title: const Text("Update Contact"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: phoneController,
              decoration: InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 30),
            
            // Nút Update
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () async {
                  await CrudServices().updateContact(
                    id,
                    nameController.text,
                    phoneController.text,
                    emailController.text,
                  );
                  if (context.mounted) Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFDEEE9),
                  foregroundColor: const Color(0xFF8D6E63),
                  shape: const StadiumBorder(),
                  elevation: 0,
                ),
                child: const Text("Update", style: TextStyle(fontSize: 18)),
              ),
            ),
            
            const SizedBox(height: 15),
            
            // Nút Delete (Màu trắng, viền xám)
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () async {
                  await CrudServices().deleteContact(id);
                  if (context.mounted) Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.grey, width: 0.5),
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  "Delete",
                  style: TextStyle(fontSize: 18, color: Color(0xFF8D6E63)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}