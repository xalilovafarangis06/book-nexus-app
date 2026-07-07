import 'package:flutter/material.dart';

class TagChips extends StatelessWidget {
  final List<String> tags;

  const TagChips({
    super.key,
    this.tags = const [
      'Personal growth',
      'Culture & Society',
      'Fiction',
      'Mind & Philosophy',
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: tags.map((tag) => _buildChip(tag)).toList(),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}