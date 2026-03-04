import 'dart:convert';
import 'package:chatapp_pamultiplatform/model/contact.dart';
import 'package:http/http.dart' as http;



class ContactService {
  final String baseUrl = "https://69a5d932885dcb6bd6a97738.mockapi.io/contact";

  Future<List<Contact>> fetchContacts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((json) => Contact.fromJson(json)).toList().reversed.toList();
      } else {
        throw Exception("Gagal ambil data kontak: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error Koneksi: $e");
    }
  }

  Future<Contact> createContact(String name, String phone) async {

    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "phone": phone,
          "createdAt": DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 201) { // 201 artinya Created
        return Contact.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Gagal menambah kontak: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error Koneksi: $e");
    }
  }
}


