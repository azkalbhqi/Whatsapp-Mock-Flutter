import 'package:chatapp_pamultiplatform/model/contact.dart';
import 'package:chatapp_pamultiplatform/presentation/ChatRoomScreen.dart';
import 'package:chatapp_pamultiplatform/presentation/AddContactScreen.dart'; // Pastikan import ini ada
import 'package:chatapp_pamultiplatform/service/contact_service.dart';
import 'package:chatapp_pamultiplatform/widget/searchBar.dart';
import 'package:chatapp_pamultiplatform/widget/theme/theme_data.dart';
import 'package:flutter/material.dart';

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  List<Contact> allContacts = [];
  List<Contact> filteredContacts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    setState(() => isLoading = true);
    try {
      final data = await ContactService().fetchContacts();
      setState(() {
        allContacts = data;
        filteredContacts = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);

      debugPrint("Error load contacts: $e");
    }
  }

  void _filterContacts(String query) {
    setState(() {
      filteredContacts = allContacts
          .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("WhatsApp PAML")),
      body: Column(
        children: [
          CSearchBar(onSearch: _filterContacts),
          Expanded(
            child: isLoading && allContacts.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
              // Warna loading circle (sesuai tema kamu)
              color: Colors.white,
              backgroundColor: AppTheme.Primary,
              // Fungsi yang dijalankan saat ditarik
              onRefresh: () async {
                await _loadContacts();
              },
              child: ListView.builder(
                // Penting: Agar bisa ditarik meski list sedikit/kosong
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: filteredContacts.length,
                itemBuilder: (context, index) {
                  final contact = filteredContacts[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(contact.avatar),
                    ),
                    title: Text(contact.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(contact.phone),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatRoomScreen(contact: contact),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddContactScreen()),
          );

          if (result == true) {
            _loadContacts();
          }
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }
}