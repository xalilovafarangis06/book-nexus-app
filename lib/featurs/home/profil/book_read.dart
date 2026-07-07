import 'package:cosmic/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookRead extends StatelessWidget {
  const BookRead({super.key});

  static const Color backgroundColor = Color(0xFF141416);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildTitle(),
                    const SizedBox(height: 20),
                    _buildParagraphs(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.white,
              size: 28,
            ),
            onPressed: () => Navigator.maybePop(context),
          ),
          Row(
            children: [
              IconButton(
                style: IconButton.styleFrom(foregroundColor: AppColors.primary),
                icon: const Icon(Icons.play_circle_outline, size: 20),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.headphones_outlined,
                  color: Colors.white,
                  size: 22,
                ),
                onPressed: () {
                  context.push('/Nowplaying');
                },
              ),
              IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'What is in it for me? Learn how to become an effecive unofficial '
      'project manager',
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
    );
  }

  Widget _buildParagraphs() {
    final paragraphs = [
      'Far far away, behind the word mountains, far from the countries '
          'Vokalia and Consonantia, there live the blind texts. Separated '
          'they live in Bookmarksgrove right at the coast of the Semantics, '
          'a large language ocean. A small river named Duden flows by their '
          'place and supplies it with the necessary regelialia. It is a '
          'paradisematic country, in which roasted parts of sentences fly '
          'into your mouth.',
      'The Big Oxmox advised her not to do so, because there were '
          'thousands of bad Commas, wild Question Marks and devious '
          'Semikoli, but the Little Blind Text didn\'t listen.',
      'Little Blind Text didn\'t listen. She packed her seven versalia, '
          'put her initial into the belt and made herself on the way.',
      'Bookmarksgrove, the headline of Alphabet Village and the subline '
          'of her own road, the Line Lane. Pityful a rhetoric question ran '
          'over her cheek, then',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paragraphs
          .map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Text(
                p,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
