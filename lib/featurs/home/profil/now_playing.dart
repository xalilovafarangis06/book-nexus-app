import 'package:cosmic/core/constants/app_assets.dart' show AppAssets;
import 'package:cosmic/core/constants/app_colors.dart';
import 'package:cosmic/core/widgets/my_musiqa.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NowPlaying extends StatefulWidget {
  const NowPlaying({super.key});

  @override
  State<NowPlaying> createState() => _NowPlayingState();
}

class _NowPlayingState extends State<NowPlaying> {
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: _buildCoverHeader(),
              ),

              InkWell(
                onTap: () {
                  context.push('/Explore');
                },
                child: MyMusiqa(),
              ),
              SizedBox(height: 25),

              _buildBookInfoCard(),
              SizedBox(height: 25),

              MyMusiqa1(),
              SizedBox(height: 25),

              _buildAboutSection(),
              SizedBox(height: 25),

              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: Image(
                  width: double.infinity,
                  image: AssetImage(AppAssets.rasm2),
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: true,
        selectedFontSize: 20,
        unselectedFontSize: 10,

        unselectedItemColor: Colors.white,
        fixedColor: Colors.white,
        backgroundColor: Colors.black.withValues(alpha: .5),
        onTap: (value) {
          setState(() {
            selected = value;
          });
        },
        currentIndex: selected,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_music_sharp),
            label: 'Library',
          ),
        ],
      ),
    );
  }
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
              'Project Management for the\n Unofficial Project Manager',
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
        textAlign: TextAlign.left,
        'Getting Along (2022) describes the importance of\n workplace '
        'interactions and their effects on\n productivity and creavity.',
        style: TextStyle(color: Colors.white54, fontSize: 13, height: 1.5),
      ),
    ],
  );
}
