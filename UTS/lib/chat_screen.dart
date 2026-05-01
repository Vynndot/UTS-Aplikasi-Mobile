import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Chat Komunitas',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari...',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey.shade100, // Warna abu-abu terang
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // List Chat
          Expanded(
            child: ListView(
              children: [
                _buildChatItem(
                  context: context,
                  title: 'Gaming',
                  sender: 'Hasan',
                  message: 'Ada yang main Mobile Legends gak ...',
                  time: '1 hari yl',
                ),
                _buildChatItem(
                  context: context,
                  title: 'Memasak',
                  sender: 'Udin',
                  message: 'Suka resep referensinya dari yang men...',
                  time: '1 hari yl',
                ),
                _buildChatItem(
                  context: context,
                  title: 'Olahraga',
                  sender: 'Hasan',
                  message: 'Please bantu trik bola pantul!',
                  time: '3 hari yl',
                ),
                _buildChatItem(
                  context: context,
                  title: 'Yuman',
                  sender: 'Yuman',
                  message: 'woy',
                  time: '3 hari yl',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper untuk merender setiap item chat
  Widget _buildChatItem({
    required BuildContext context,
    required String title,
    required String sender,
    required String message,
    required String time,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 8.0,
      ),
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: Colors.blue.shade50,
        child: Icon(Icons.person, color: Colors.blue.shade400, size: 32),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      subtitle: RichText(
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        text: TextSpan(
          style: const TextStyle(color: Colors.grey, fontSize: 14),
          children: [
            TextSpan(
              text: '$sender: ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            TextSpan(text: message),
          ],
        ),
      ),
      trailing: Text(
        time,
        style: const TextStyle(color: Colors.grey, fontSize: 12),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailScreen(chatTitle: title),
          ),
        );
      },
    );
  }
}

// HALAMAN RUANG OBROLAN
class ChatDetailScreen extends StatelessWidget {
  final String chatTitle;

  const ChatDetailScreen({super.key, required this.chatTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.blue.shade50,
              child: Icon(Icons.person, color: Colors.blue.shade400, size: 24),
            ),
            const SizedBox(width: 12),
            Text(
              chatTitle,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'Ini adalah ruang obrolan untuk $chatTitle\nFitur chat selengkapnya akan segera hadir!',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
