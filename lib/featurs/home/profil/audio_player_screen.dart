import 'dart:typed_data';

import 'package:cosmic/core/constants/app_assets.dart';
import 'package:cosmic/core/widgets/matn_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  final picker = ImagePicker();
  Uint8List? selectedImageBytes;
  XFile? selectedImage;
  bool isPlaying = true;
  double progress = 0.0;

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() {
        selectedImage = image;
        selectedImageBytes = bytes;
      });
    }
  }

  static const Color backgroundColor = Color(0xFF141416);
  static const Color accentGreen = Color(0xFFCFE8C0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    _buildCoverArt(),
                    const SizedBox(height: 28),
                    _buildTitleSection(),
                    const SizedBox(height: 20),
                    _buildProgressBar(),
                    const SizedBox(height: 12),
                    _buildControls(),
                    const SizedBox(height: 16),
                    _buildBottomRow(),
                  ],
                ),
              ),
            ),
            MatnCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              context.push('Bookread');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCoverArt() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 240,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.royan2),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2C2A4A), Color(0xFF8A3E1E)],
            ),
          ),
          child: Center(
            child: Text(
              'FUTURAMA',
              style: TextStyle(
                color: Colors.white.withOpacity(0.15),
                fontSize: 40,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
          ),
        ),
        Column(mainAxisAlignment: MainAxisAlignment.end,
          children: [
            selectedImageBytes != null
                ? ClipRRect(borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.memory(
                      selectedImageBytes!,
                      height: 150,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                )
                : Icon(Icons.broken_image),
          ],
        ),
      ],
    );
  }

  Widget _buildTitleSection() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Futurama',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'By Kory Kogon, Suzette Blakemore, and James wood',
          style: TextStyle(color: Colors.white54, fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 3,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
            activeTrackColor: Colors.white,
            inactiveTrackColor: Colors.white24,
            thumbColor: Colors.white,
          ),
          child: Slider(
            value: progress,
            onChanged: (value) => setState(() => progress = value),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '0:00',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              Text(
                '-2:08',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          icon: const Icon(Icons.skip_previous, color: Colors.white, size: 26),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.replay_10, color: Colors.white, size: 26),
          onPressed: () {},
        ),
        GestureDetector(
          onTap: () => setState(() => isPlaying = !isPlaying),
          child: Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: accentGreen,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {
                pickImage();
              },
              icon: Icon(
                isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.black,
                size: 30,
              ),
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.forward_10, color: Colors.white, size: 26),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.skip_next, color: Colors.white, size: 26),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildBottomRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(
            Icons.nightlight_round,
            color: Colors.white70,
            size: 22,
          ),
          onPressed: () {},
        ),
        Text(
          '1.0x',
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
