import 'package:flutter/material.dart';

class Trending extends StatelessWidget {
  const Trending({super.key});

  @override
  Widget build(BuildContext context) {
    return  Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _buildTag(
          icon: Icons.local_fire_department,
          label: 'Trending',
          bgColor: const Color(0xFFDCFCE7),
          textColor: const Color(0xFF166534),
          borderColor: Colors.transparent,
        ),
        _buildTag(
          icon: Icons.menu_book_outlined,
          label: '5-minutes read',
          bgColor: const Color(0xFF1A1A1A),
          textColor: Colors.white,
          borderColor: const Color(0xFF333333),
        ),
        _buildTag(
          icon: Icons.headphones_outlined,
          label: 'Quick listen',
          bgColor: const Color(0xFF1A1A1A),
          textColor: Colors.white,
          borderColor: const Color(0xFF333333),
        ),
      ],
    );
  }
  Widget _buildTag({
    required IconData icon,
    required String label,
    required Color bgColor,
    required Color textColor,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor, width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: textColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
