class Contact {
  final String id;
  final String name;
  final String avatar;
  final String phone;
  final bool isOnline;
  final DateTime createdAt;

  Contact({
    required this.id,
    required this.name,
    required this.avatar,
    required this.phone,
    required this.isOnline,
    required this.createdAt,
  });

  // Factory untuk convert dari JSON ke Object
  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      id: json['id'],
      name: json['name'],
      avatar: json['avatar'],
      phone: json['phone'],
      isOnline: json['isOnline'], // Assuming 'isOnline' is a boolean

      createdAt: DateTime.parse(json['createdAt']), // Auto parse string ke DateTime
    );
  }

  // Method buat convert balik ke Map (kalau butuh simpan ke local storage/API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}