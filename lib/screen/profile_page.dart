import 'package:flutter/material.dart';

const Color primaryPastel = Color(0xFFC3A3E2);
const Color accentPastel = Color(0xFFE0BBE4);
const Color darkText = Color(0xFF6A1B9A);

class ProfilePage extends StatelessWidget {
  final String? username;
  final bool isStandalone;

  const ProfilePage({super.key, this.username, this.isStandalone = true});

  static const String nama = "AMANDA NEYLA RUSY DIYANA";
  static const String nim = "124230044";
  static const String ttl = "Gresik, 11 Maret 2005";
  static const String hobi = "Digital Art & Videography";

  Widget _buildSimpleInfoRow(String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryPastel, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: isStandalone
          ? AppBar(
              title: const Text(
                "Profil Mahasiswa 🎓",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: darkText,
              elevation: 4,
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 40, bottom: 30),
              decoration: const BoxDecoration(
                color: accentPastel,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 65,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/profile.jpg"),
                    onBackgroundImageError: (exception, stackTrace) =>
                        const Icon(
                          Icons.person_outline,
                          size: 60,
                          color: darkText,
                        ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    nama,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: darkText,
                    ),
                  ),
                  Text(
                    "Mahasiswa Sistem Informasi",
                    style: TextStyle(
                      fontSize: 14,
                      color: darkText.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            _buildSimpleInfoRow("NIM", nim, Icons.credit_card),
            const Divider(
              color: accentPastel,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
            _buildSimpleInfoRow("Tempat, Tgl Lahir", ttl, Icons.cake),
            const Divider(
              color: accentPastel,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
            _buildSimpleInfoRow("Hobi", hobi, Icons.palette),
            const Divider(
              color: accentPastel,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
            _buildSimpleInfoRow("Email", "amndneaa11@gmail.com", Icons.email),
          ],
        ),
      ),
    );
  }
}
