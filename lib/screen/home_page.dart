import 'package:flutter/material.dart';
import 'package:latihankuismobile/data/game_store_data.dart';
import 'package:latihankuismobile/screen/login_page.dart';
import 'package:latihankuismobile/screen/detail_page.dart';
import 'package:latihankuismobile/screen/profile_page.dart';

const Color purplePrimary = Color(0xFF6A1B9A);
const Color creamBackground = Color(0xFFFAF0E6);
const Color darkText = Color(0xFF333333);
const Color goldAccent = Color(0xFFFFAA00);
const Color lavenderAccent = Color(0xFFE1BEE7);

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) {
          return const LoginPage();
        },
      ),
      (route) => false,
    );
  }

  Widget _gameStoreCard(BuildContext context, int index) {
    final game = gameList[index];

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(game: game)),
        );
      },
      child: Card(
        elevation: 6,
        shadowColor: purplePrimary.withOpacity(0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: lavenderAccent, width: 1),
        ),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(14),
                ),
                child: Image.network(
                  game.imageUrls[0],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.broken_image,
                      color: darkText.withOpacity(0.5),
                      size: 50,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 8.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    game.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: purplePrimary,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star, color: goldAccent, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        "${game.reviewAverage.toStringAsFixed(1)}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: darkText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ubah format username menjadi huruf kapital di awal (Amanda)
    final capitalizedUsername =
        username[0].toUpperCase() + username.substring(1).toLowerCase();

    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        title: const Text(
          "Game Store",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: purplePrimary,
        elevation: 6,
        actions: [
          IconButton(
            onPressed: () {
              // Kirim username ke ProfilePage
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
            icon: const Icon(Icons.person, color: goldAccent),
            tooltip: "Profil",
          ),
          IconButton(
            onPressed: () {
              _logout(context);
            },
            icon: const Icon(Icons.exit_to_app, color: Colors.white),
            tooltip: "Logout",
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: purplePrimary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: purplePrimary, width: 1.5),
              ),
              child: Text(
                "Selamat Datang, $capitalizedUsername! 🎮",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: purplePrimary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  return _gameStoreCard(context, index);
                },
                itemCount: gameList.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
