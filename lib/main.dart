import 'package:flutter/material.dart';
import 'package:chatapp_pamultiplatform/presentation/ContactListScreen.dart';
import 'package:chatapp_pamultiplatform/widget/theme/theme_data.dart';


void main() {
  runApp(const WhatsAppMockApp());
}

class WhatsAppMockApp extends StatelessWidget {
  const WhatsAppMockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp PAML',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      home: const ContactListScreen(),
    );
  }
}