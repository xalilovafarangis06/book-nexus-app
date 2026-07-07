import 'package:flutter/material.dart';

class MatnCard extends StatelessWidget {
  final String text;
  final VoidCallback? onExpandTap;
  final VoidCallback? onShareTap;

  const MatnCard({
    super.key,
    this.text =
        'Far far away, behind the word mountains, far from the countries '
        'Vokalia and Consonantia, there live the blind texts. Separated '
        'they live in Bookmarksgrove right at the coast of the Semantics, '
        'a large language ocean. A small river named Duden flows by their '
        'place and supplies it with the necessary regelialia. It is a '
        'paradisematic country, in which roasted parts of sentences fly '
        'into your mouth.',
    this.onExpandTap,
    this.onShareTap,
  });

  static const Color cardColor = Color(0xFF2A2B4A);
  static const Color accentGreen = Color(0xFFCFE8C0);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical:   8.0),
      child: Container(
        
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.blueAccent.withOpacity(0.5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Readings',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap: onExpandTap,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: accentGreen,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.open_in_full,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: onShareTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                icon: const Icon(Icons.share, size: 16,color: Colors.white,),
                label: const Text(
                  'Share',
                  style: TextStyle(fontWeight: FontWeight.w600,color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}