import 'package:flutter/material.dart';
import 'package:latihankuismobile/models/game_store_model.dart';
import 'package:url_launcher/url_launcher.dart';

const Color purplePrimary = Color(0xFF6A1B9A);
const Color creamBackground = Color(0xFFFAF0E6);
const Color darkText = Color(0xFF333333);
const Color goldAccent = Color(0xFFFFAA00);
const Color lavenderAccent = Color(0xFFE1BEE7);

class DetailPage extends StatelessWidget {
  final GameStore game;

  const DetailPage({super.key, required this.game});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      print('Could not launch $uri');
    }
  }

  Widget _buildInfoText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "$label: ",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: purplePrimary,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(color: darkText),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        title: Text(
          game.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: purplePrimary,
        elevation: 6,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: purplePrimary.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Image.network(
                    game.imageUrls[0],
                    height: 280,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 280,
                      color: lavenderAccent,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: purplePrimary,
                          size: 60,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            Text(
              game.name,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w900,
                color: purplePrimary,
              ),
            ),
            const SizedBox(height: 10),

            _buildInfoText("Tanggal Rilis", game.releaseDate),
            _buildInfoText("Harga", game.price),
            const SizedBox(height: 5),

            Row(
              children: [
                const Icon(Icons.star, color: goldAccent, size: 22),
                const SizedBox(width: 5),
                Text(
                  "Review: ${game.reviewAverage.toStringAsFixed(1)} (${game.reviewCount} ulasan)",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: purplePrimary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: game.tags
                  .map(
                    (tag) => Chip(
                      label: Text(tag),
                      backgroundColor: lavenderAccent,
                      labelStyle: const TextStyle(
                        color: purplePrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: purplePrimary, width: 1),
                      ),
                    ),
                  )
                  .toList(),
            ),

            const Divider(height: 40, color: purplePrimary),

            const Text(
              "Tentang Game Ini",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: purplePrimary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              game.about,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: darkText,
              ),
            ),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton.icon(
                onPressed: () async {
                  await _launchUrl(game.linkStore);
                },
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                label: const Text(
                  "Dapatkan Sekarang di Store",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: purplePrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 10,
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Gallery Gambar",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: purplePrimary,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: game.imageUrls.length,
                itemBuilder: (context, index) {
                  if (game.imageUrls.length <= 1) {
                    return const Center(
                      child: Text(
                        "Tidak ada gambar galeri tambahan.",
                        style: TextStyle(color: darkText),
                      ),
                    );
                  }

                  if (index == 0) return const SizedBox.shrink();

                  return Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        game.imageUrls[index],
                        fit: BoxFit.cover,
                        width: 220,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 220,
                          color: lavenderAccent,
                          child: const Icon(
                            Icons.broken_image,
                            color: purplePrimary,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
