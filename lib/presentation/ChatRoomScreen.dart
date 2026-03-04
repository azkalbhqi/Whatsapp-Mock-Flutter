import 'package:chatapp_pamultiplatform/model/chat.dart';
import 'package:chatapp_pamultiplatform/model/contact.dart';
import 'package:chatapp_pamultiplatform/service/chat_service.dart';
import 'package:chatapp_pamultiplatform/widget/theme/theme_data.dart';
import 'package:flutter/material.dart';

class ChatRoomScreen extends StatefulWidget {
  final Contact contact;
  const ChatRoomScreen({super.key, required this.contact});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<Chat> messages = [];

  @override
  void initState() {
    super.initState();
    _fetchMessages();
  }

  void _fetchMessages() async {
    final data = await ChatService().fetchChats();
    setState(() => messages = data);
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  void _handleSend() async {
    if (_controller.text.isEmpty) return;
    String text = _controller.text;
    _controller.clear();

    try {
      final newMsg = await ChatService().createChat(text);
      setState(() {
        messages.add(newMsg);
      });
      _scrollToBottom();
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background, //background dari theme
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(radius: 18,
                backgroundImage: NetworkImage(widget.contact.avatar)),
            const SizedBox(width: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    widget.contact.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)
                ),
                Text(widget.contact.isOnline ? "online" : "offline",
                    style: const TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 12,
                    )
                )
              ],
            )
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              // Kasih padding horizontal agar bubble tidak nempel ke pinggir layar
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final m = messages[index];
                return Align(
                  alignment: m.isSender ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: m.isSender ? AppTheme.BubbleMe : AppTheme.BubbleOther,
                      borderRadius: BorderRadius.circular(15).copyWith(
                        bottomRight: m.isSender ? Radius.zero : const Radius.circular(15),
                        bottomLeft: m.isSender ? const Radius.circular(15) : Radius.zero,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        )
                      ],
                    ),
                    child: Text(
                      m.chat,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                );
              },
            ),
          ),
          // Bagian Input Chat
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 8.0, right: 8.0, bottom: 12.0, top: 4.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Ketik pesan...",
                        filled: true,
                        fillColor: Colors.white,
                        // Style border otomatis ikut ThemeData yang kamu buat di main.dart
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: AppTheme.Secondary,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: _handleSend,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}