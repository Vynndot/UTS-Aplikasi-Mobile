import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _isEmailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendResetLink() {
    setState(() {
      _isEmailSent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 40.0,
            ),
            child: _isEmailSent ? _buildSuccessView() : _buildInputView(),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 24.0, top: 16.0),
        child: _isEmailSent ? _buildSuccessFooter() : _buildInputFooter(),
      ),
    );
  }

  // FORM INPUT EMAIL
  Widget _buildInputView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        const Text(
          'Lupa Password?',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const Text(
          'Masukkan Email Anda Dan Kami Akan Mengirimkan Link\nUntuk Mereset Password Anda.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.5),
        ),
        const SizedBox(height: 40),

        // Ikon Amplop Bulat
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.blue.shade50,
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF1565C0),
            ),
            child: const Icon(
              Icons.mail_outline,
              color: Colors.white,
              size: 50,
            ),
          ),
        ),
        const SizedBox(height: 40),

        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'contoh@email.com',
          ),
        ),
        const SizedBox(height: 8),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Masukkan Email Yang Sudah Terdaftar Pada HobbyHub',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),
        const SizedBox(height: 32),

        ElevatedButton(
          onPressed: _sendResetLink,
          child: const Text('Kirim Link Reset Password'),
        ),
      ],
    );
  }

  Widget _buildInputFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Ingat password anda? ',
          style: TextStyle(color: Colors.grey),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Text(
            'LOGIN KEMBALI',
            style: TextStyle(
              color: Color(0xFF1565C0),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // EMAIL TERKIRIM SUKSES
  Widget _buildSuccessView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black87,
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 40),
        ),
        const SizedBox(height: 32),
        const Text(
          'Email Terkirim',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        const Text(
          'Kami Telah Mengirimkan Link Reset Password Ke\nEmail Anda.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.5),
        ),
        const SizedBox(height: 16),
        const Text(
          'Silakan Periksa Kotak Masuk (Serta Folder Spam). Jika Tidak\nMenemukannya, Link Akan Kedaluwarsa Dalam 24 Jam.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.5),
        ),
        const SizedBox(height: 40),

        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0D47A1),
          ),
          child: const Text('Kembali Ke Login'),
        ),
        const SizedBox(height: 24),

        GestureDetector(
          onTap: () {
            setState(() {
              _isEmailSent = false;
              _emailController.clear();
            });
          },
          child: const Text(
            'Kirim Ulang Email',
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessFooter() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0),
      child: Text(
        'Tips: Memeriksa Email! Pastikan Alamat Email Yang Anda\nMasukkan Benar Atau Hubungi Support Kami.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.5),
      ),
    );
  }
}
