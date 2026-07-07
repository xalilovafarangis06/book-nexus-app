import 'package:flutter/material.dart';

class MyMusiqa extends StatelessWidget {
  final VoidCallback? onReadTap;
  final VoidCallback? onPlayTap;

  const MyMusiqa({
    super.key,
    this.onReadTap,
    this.onPlayTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1B3D),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF3B6FE0), width: 1.5),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: onReadTap,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.menu_book_outlined,
                          color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Read Nexus',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            VerticalDivider(
              color: const Color(0xFF3B6FE0).withOpacity(0.6),
              thickness: 1,
              width: 1,
              indent: 8,
              endIndent: 8,
            ),
            Expanded(
              child: InkWell(
                onTap: onPlayTap,
                borderRadius: const BorderRadius.horizontal(
                  right: Radius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.headphones_outlined,
                          color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Play Nexus',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}


class MyMusiqa1 extends StatelessWidget {
  final VoidCallback? onReadTap;
  final VoidCallback? onPlayTap;

  const MyMusiqa1({
    super.key,
    this.onReadTap,
    this.onPlayTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1B3D),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF3B6FE0), width: 1.5),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: onReadTap,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.access_time,
                          color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        '18 min',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            VerticalDivider(
              color: const Color(0xFF3B6FE0).withOpacity(0.6),
              thickness: 1,
              width: 1,
              indent: 8,
              endIndent: 8,
            ),
            Expanded(
              child: InkWell(
                onTap: onPlayTap,
                borderRadius: const BorderRadius.horizontal(
                  right: Radius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.lightbulb,
                          color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        '6 key ideas',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}