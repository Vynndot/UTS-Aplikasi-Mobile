import 'package:flutter/material.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isPrivateAccount = true;
  bool _isLikesNotif = true;
  bool _isCommentsNotif = true;
  bool _isNewFollowerNotif = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pengaturan',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // AKUN
          const Text(
            'Akun',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          _buildCardItem(
            icon: Icons.person_outline,
            title: 'Ubah Profile',
            subtitle: 'Nama, bio, foto profil',
            hasArrow: true,
            onTap: () {},
          ),
          _buildCardItem(
            icon: Icons.lock_outline,
            title: 'Ubah Password',
            subtitle: 'Ganti Password Akun Anda',
            hasArrow: true,
            onTap: () {},
          ),

          const SizedBox(height: 16),
          // PRIVASI DAN KEAMANAN
          const Text(
            'Privasi dan Keamanan',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          _buildToggleItem(
            icon: Icons.shield_outlined,
            title: 'Akun Privat',
            subtitle: 'Hanya pengikut yang bisa melihat postingan',
            value: _isPrivateAccount,
            onChanged: (val) => setState(() => _isPrivateAccount = val),
          ),

          const SizedBox(height: 16),

          // NOTIFIKASI
          const Text(
            'Notifikasi',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          _buildToggleItem(
            icon: Icons.notifications_none,
            title: 'Likes',
            subtitle: 'Notifikasi saat ada yang menyukai postingan',
            value: _isLikesNotif,
            onChanged: (val) => setState(() => _isLikesNotif = val),
          ),
          _buildToggleItem(
            icon: Icons.notifications_none,
            title: 'Komentar',
            subtitle: 'Notifikasi untuk komentar baru',
            value: _isCommentsNotif,
            onChanged: (val) => setState(() => _isCommentsNotif = val),
          ),
          _buildToggleItem(
            icon: Icons.notifications_none,
            title: 'Pengikut Baru',
            subtitle: 'Notifikasi saat ada yang mengikuti',
            value: _isNewFollowerNotif,
            onChanged: (val) => setState(() => _isNewFollowerNotif = val),
          ),

          const SizedBox(height: 16),

          const Text(
            'Tampilan',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          _buildCardItem(
            icon: Icons.language_outlined,
            title: 'Bahasa',
            subtitle: 'Indonesia',
            hasArrow: true,
            onTap: () => _showLanguageDialog(context),
          ),

          const SizedBox(height: 16),

          const Text(
            'Lainnya',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          _buildCardItem(
            icon: Icons.help_outline,
            title: 'Tentang',
            subtitle: 'Versi 1.0.0',
            hasArrow: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),

          const SizedBox(height: 24),

          // TOMBOL KELUAR DARI AKUN
          _buildCardItem(
            icon: Icons.logout,
            title: 'Keluar dari Akun',
            subtitle: '',
            iconColor: Colors.red,
            textColor: Colors.red,
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // Desain Kotak Terpisah
  Widget _buildCardItem({
    required IconData icon,
    required String title,
    required String subtitle,
    bool hasArrow = false,
    Color iconColor = Colors.black87,
    Color textColor = Colors.black,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.grey.shade300),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: ListTile(
              leading: Icon(icon, color: iconColor, size: 28),
              title: Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: textColor,
                ),
              ),
              subtitle: subtitle.isNotEmpty
                  ? Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    )
                  : null,
              trailing: hasArrow
                  ? const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.black87,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: ListTile(
          leading: Icon(icon, color: Colors.black87, size: 28),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          trailing: Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF1565C0),
          ),
        ),
      ),
    );
  }

  // PILIH BAHASA
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(
                          Icons.g_translate,
                          color: Colors.black87,
                          size: 24,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Pilih Bahasa',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.close,
                        color: Colors.black87,
                        size: 24,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Tombol Indonesia
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Colors.black87),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Indonesia',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Tombol English
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Colors.black87),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'English',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// TENTANG APLIKASI
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Row(
              children: const [
                Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 16),
                SizedBox(width: 8),
                Text(
                  'Tentang Aplikasi',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Tentang Kami',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'HobbyHub Adalah platform Sosial Yang Menghubungkan Orang-Orang Dengan Minat Dan Hobi Yang Sama.',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
