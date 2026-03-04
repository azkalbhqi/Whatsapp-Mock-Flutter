class Chat {
  final String id;
  final String chat;
  final bool isSender; // true jika kita yang kirim, false jika lawan bicara
  final DateTime createdAt;

  Chat({
    required this.id,
    required this.chat,
    required this.isSender,
    required this.createdAt,
  });

  // Factory constructor
  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      id: json['id'],
      chat: json['chat'],
      isSender: json['sender'], // Mapping dari field "sender" di JSON
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  // Post tojson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chat': chat,
      'sender': isSender,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}