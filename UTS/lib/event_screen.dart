import 'package:flutter/material.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  bool _isAllEvents = true;
  final List<Map<String, dynamic>> _eventData = [
    {
      'id': 1,
      'category': 'Memasak',
      'title': 'Kelas Memasak',
      'date': 'Minggu, 5 Maret 2026',
      'time': '09:00 - 12:00 AM',
      'location': 'Studio Masak Bersama',
      'participants': '10 Peserta',
      'statusText': '',
      'statusColor': Colors.transparent,
      'isRegistered': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1653233797467-1a528819fd4f?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    },
    {
      'id': 2,
      'category': 'Traveling',
      'title': 'Muncak',
      'date': 'Sabtu, 10 April 2026',
      'time': '06:00 - Selesai',
      'location': 'Gunung Prau',
      'participants': '15 Peserta',
      'statusText': 'Tersedia',
      'statusColor': Colors.green,
      'isRegistered': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?auto=format&fit=crop&w=600&q=80',
    },
    {
      'id': 3,
      'category': 'Coding',
      'title': 'Kelas Coding',
      'date': 'Senin, 15 April 2026',
      'time': '19:00 - 21:00 PM',
      'location': 'Zoom Meeting',
      'participants': '50 Peserta',
      'statusText': 'Terdaftar',
      'statusColor': Colors.blue.shade700,
      'isRegistered': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=600&q=80',
    },
  ];

  // Fungsi saat tombol Daftar / Batal ditekan
  void _toggleRegistration(int eventId) {
    setState(() {
      // Cari event berdasarkan ID
      int index = _eventData.indexWhere((event) => event['id'] == eventId);
      if (index != -1) {
        bool currentStatus = _eventData[index]['isRegistered'];

        // Balik statusnya
        _eventData[index]['isRegistered'] = !currentStatus;

        // Ubah badge "Tersedia/Terdaftar"
        if (!currentStatus) {
          _eventData[index]['statusText'] = 'Terdaftar';
          _eventData[index]['statusColor'] = Colors.blue.shade700;

          // Munculkan notifikasi
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Berhasil mendaftar di ${_eventData[index]['title']}',
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 1),
            ),
          );
        } else {
          if (_eventData[index]['category'] == 'Traveling') {
            _eventData[index]['statusText'] = 'Tersedia';
            _eventData[index]['statusColor'] = Colors.green;
          } else {
            _eventData[index]['statusText'] = '';
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> displayedEvents = _isAllEvents
        ? _eventData
        : _eventData.where((event) => event['isRegistered'] == true).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Acara & Pertemuan',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // TAB TOGGLE (Semua Event | Event Saya)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            padding: const EdgeInsets.all(4.0),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildTabButton('Semua Event', _isAllEvents, true),
                ),
                Expanded(
                  child: _buildTabButton('Event Saya', !_isAllEvents, false),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // DAFTAR EVENT
          Expanded(
            child: displayedEvents.isEmpty
                ? const Center(
                    child: Text(
                      'Kamu belum mendaftar di event manapun.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    itemCount: displayedEvents.length,
                    itemBuilder: (context, index) {
                      final event = displayedEvents[index];
                      return EventCard(
                        category: event['category'],
                        title: event['title'],
                        date: event['date'],
                        time: event['time'],
                        location: event['location'],
                        participants: event['participants'],
                        statusText: event['statusText'],
                        statusColor: event['statusColor'],
                        isRegistered: event['isRegistered'],
                        imageUrl: event['imageUrl'],
                        onToggle: () => _toggleRegistration(event['id']),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Fungsi pembantu untuk membuat tombol Tab
  Widget _buildTabButton(String title, bool isActive, bool isLeft) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isAllEvents = isLeft;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    spreadRadius: 1,
                    blurRadius: 4,
                  ),
                ]
              : [],
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.blue.shade800 : Colors.grey.shade600,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}

// WIDGET KARTU EVENT
class EventCard extends StatelessWidget {
  final String category;
  final String title;
  final String date;
  final String time;
  final String location;
  final String participants;
  final String statusText;
  final Color statusColor;
  final bool isRegistered;
  final String? imageUrl;
  final VoidCallback onToggle;

  const EventCard({
    super.key,
    required this.category,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.participants,
    required this.statusText,
    required this.statusColor,
    required this.isRegistered,
    this.imageUrl,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imageUrl != null)
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.network(
                    imageUrl!,
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                if (statusText.isNotEmpty)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        statusText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildDetailRow(Icons.calendar_today_outlined, date),
                      const SizedBox(height: 6),
                      _buildDetailRow(Icons.access_time_outlined, time),
                      const SizedBox(height: 6),
                      _buildDetailRow(Icons.location_on_outlined, location),
                      const SizedBox(height: 6),
                      _buildDetailRow(Icons.people_outline, participants),
                    ],
                  ),
                ),

                // TOMBOL DAFTAR / BATAL
                ElevatedButton(
                  onPressed: onToggle,
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size.zero,
                    backgroundColor: isRegistered
                        ? Colors.white
                        : const Color(0xFF1565C0),
                    foregroundColor: isRegistered ? Colors.red : Colors.white,
                    side: isRegistered
                        ? const BorderSide(color: Colors.red)
                        : BorderSide.none,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 10,
                    ),
                  ),
                  child: Text(
                    isRegistered ? 'Batal' : 'Daftar',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
