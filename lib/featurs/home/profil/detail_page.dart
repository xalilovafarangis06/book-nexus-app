import 'package:cosmic/core/constants/app_assets.dart';
import 'package:cosmic/core/widgets/book_card.dart' show BookCard;
import 'package:cosmic/core/widgets/my_musiqa.dart';
import 'package:cosmic/core/widgets/show_all.dart' show ShowAll;
import 'package:cosmic/core/widgets/tag_chips.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  static const Color backgroundColor = Color(0xFF141416);
  static const Color cardColor = Color(0xFF232326);
  static const Color chipColor = Color(0xFF2C2C2F);
  static const Color accentGreen = Color(0xFF7ED957);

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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCoverHeader(),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          InkWell(
                            onTap: () {
                              context.push('/Audioplayerscreen');
                            },
                            child: MyMusiqa(),
                          ),
                          const SizedBox(height: 16),
                          _buildBookInfoCard(),
                          const SizedBox(height: 16),
                          MyMusiqa1(),
                          const SizedBox(height: 20),
                          _buildAboutSection(),
                          const SizedBox(height: 16),
                          TagChips(),
                          const SizedBox(height: 24),
                          _buildChaptersSection(),
                          const SizedBox(height: 20),
                          _buildAuthorCard(),
                          const SizedBox(height: 24),
                          ShowAll(
                            title: 'Simillar Books',
                            books: [
                              BookCard(
                                author: 'Mark mcallister',
                                duration: '5m',
                                image: 'assets/images/mark2.png',
                                title: 'The good guy',
                                subtitle: 'Mark mcallister',
                                views: '8m',
                              ),
                              BookCard(
                                image: 'assets/images/royan2.png',
                                title: 'Futurame',
                                subtitle: 'Michael Douglas jr.',
                                author: "Michael Douglas Jr.",
                                duration: '15m',
                                views: '9m',
                              ),
                              BookCard(
                                image: 'assets/images/mechil2.png',
                                title: "Explore your cre...",
                                subtitle: 'Michael Douglas jr.',
                                author: 'Royryan Mercdo',
                                duration: '15m',
                                views: '15,',
                              ),
                              BookCard(
                                author: 'Mark mcallister',
                                duration: '5m',
                                image: 'assets/images/mark2.png',
                                title: 'The good guy',
                                subtitle: 'Mark mcallister',
                                views: '8m',
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.maybePop(context),
          ),
          const Text(
            'Detail page',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildCoverHeader() {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 260,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.royan2),
              fit: BoxFit.cover,
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2C2A4A), Color(0xFF6B3A22)],
            ),
          ),
          child: Center(
            child: Text(
              'FUTURAMA',
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 34,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -40,
          child: Container(
            width: 153,
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Image(
                  image: AssetImage(AppAssets.royan2),
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  child: Text(
                    'FUTURAMA',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.6),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBookInfoCard() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Project Management for the Unofficial Project Manager',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Kory Kogon, Suzette Blakemore, and James wood',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              SizedBox(height: 4),
              Text(
                'A FanklinCovey Title',
                style: TextStyle(color: Colors.white38, fontSize: 12),
              ),
            ],
          ),
        ),
        const Icon(Icons.bookmark_border, color: Colors.white70),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'About this Book',
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Getting Along (2022) describes the importance of workplace '
          'interactions and their effects on productivity and creavity.',
          style: TextStyle(color: Colors.white54, fontSize: 13, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildChaptersSection() {
    final chapters = [
      {'number': '01', 'title': 'Introducion', 'locked': false},
      {'number': '02', 'title': 'Creating the', 'locked': true},
      {'number': '03', 'title': 'Introducion', 'locked': true},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '56 Chapters',
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        ...chapters.map(
          (chapter) => _buildChapterTile(
            number: chapter['number'] as String,
            title: chapter['title'] as String,
            locked: chapter['locked'] as bool,
          ),
        ),
        _buildChapterTile(
          number: '',
          title: 'Final Summary',
          locked: true,
          isSummary: true,
        ),
      ],
    );
  }

  Widget _buildChapterTile({
    required String number,
    required String title,
    required bool locked,
    bool isSummary = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          if (!isSummary) ...[
            Text(
              number,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: isSummary ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
                if (!isSummary)
                  const Text(
                    'Subscribe to unlock all 2 key ideas fro...',
                    style: TextStyle(color: Colors.white38, fontSize: 11),
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: locked ? Colors.white10 : accentGreen,
              shape: BoxShape.circle,
            ),
            child: Icon(
              locked ? Icons.lock_outline : Icons.play_arrow,
              size: 15,
              color: locked ? Colors.white54 : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthorCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Color(0xff232538),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage(AppAssets.profile),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'James wood',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'A FanklinCovey Title',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
                Text(
                  'Managers who want to create positive work environments',
                  style: TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
