import 'package:flutter/material.dart';

class Kartochka extends StatefulWidget {
  final String title;
  final String image;
  final Color startColor;
  final Color endColor;
  final VoidCallback? ontap;

  const Kartochka(
    this.title,
    this.image,
    this.startColor,
    this.endColor, {
    this.ontap,

    super.key,
  });

  @override
  State<Kartochka> createState() => _KartochkaState();
}

class _KartochkaState extends State<Kartochka> {
  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => isPressed = true),
      onTapUp: (_) => setState(() => isPressed = false),
      onPanCancel: () => setState(() => isPressed = false),
      onTap: widget.ontap,
      child: AnimatedContainer(
        duration: const Duration(microseconds: 150),
        width: 170,
        height: 220,
        margin: EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isPressed
                ? [widget.startColor.withValues(alpha: 0.7)]
                : [widget.startColor, widget.endColor],
          ),
        ),
        child: Stack(
          children: [
             Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [widget.startColor, widget.endColor],
                  ),
                ),
              ),
            ),

            // Bosilganda ustiga chiqadigan qora "overlay"
            Positioned.fill(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 150),
                opacity: isPressed ? 0.3 : 0.0,
                child: Container(color: Colors.black),
              ),
            ),

            Positioned(
              top: 12,
              left: 16,
              child: Text(
                "''",
                style: TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withValues(alpha: 0.15),
                ),
              ),
            ),

            Positioned(
              top: 65,
              left: 16,
              right: 16,
              child: Text(
                textAlign: TextAlign.left,
                widget.title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
            ),

            Positioned(
              bottom: 35,
              right: 16,
              child: Transform.rotate(
                angle: 3.14,
                child: Text(
                  '"',
                  style: TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 0,
              left: 10,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(5),
                child: Image.asset(
                  widget.image,
                  width: 50,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
