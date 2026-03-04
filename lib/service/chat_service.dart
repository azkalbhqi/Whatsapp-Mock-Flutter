import 'dart:convert';
import 'package:chatapp_pamultiplatform/model/chat.dart';
import 'package:http/http.dart' as http;


class ChatService {
  final String baseUrl = "https://69a5d932885dcb6bd6a97738.mockapi.io/chat";

  Future<List<Chat>> fetchChats() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((json) => Chat.fromJson(json)).toList();
      } else {
        throw Exception("Gagal ambil data chat: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error Koneksi: $e");
    }
  }

  Future<Chat> createChat(String chat) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "chat": chat,
          "sender": true,
          "createdAt": DateTime.now().toIso8601String(),
        }),
      );
      if (response.statusCode == 201) {
        return Chat.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Gagal mengirim pesan: ${response.statusCode}");
      }
    }catch(e){
      throw Exception("Error Koneksi: $e");
    }
  }
}

