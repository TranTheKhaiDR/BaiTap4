import 'package:cloud_firestore/cloud_firestore.dart';

class CrudServices {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // 1. Cập nhật hàm addContact để nhận thêm email
  Future<void> addContact(String name, String phone, String email) async {
    await firestore.collection("contacts").add({
      "name": name,
      "phone": phone,
      "email": email, // Lưu email vào Firestore
    });
  }

  // 2. Lấy danh sách contact (giữ nguyên)
  Stream<QuerySnapshot> getContacts() {
    return firestore.collection("contacts").snapshots();
  }

  // 3. Cập nhật hàm updateContact để nhận và sửa thêm email
  Future<void> updateContact(
    String id,
    String name,
    String phone,
    String email, // Thêm tham số email ở đây
  ) async {
    await firestore.collection("contacts").doc(id).update({
      "name": name,
      "phone": phone,
      "email": email, // Cập nhật email mới vào Firestore
    });
  }
 
  Future<void> deleteContact(String id) async {
    await firestore.collection("contacts").doc(id).delete();
  }
}