import 'package:cosmic/featurs/pages/login_secceren.dart';
import 'package:flutter/material.dart';

class Cosmic extends StatefulWidget {
  const Cosmic({super.key});

  @override
  State<Cosmic> createState() => _CosmicState();
}

class _CosmicState extends State<Cosmic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginSecceren()),
        ),
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/cosmic.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 200),
              Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(size: Size(300, 300), painter: CirclePainter()),
                  Image(image: AssetImage("assets/images/logo.png")),
                ],
              ),
              Spacer(),
              Image(image: AssetImage('assets/images/flutter_logo.png')),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class CirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..shader = SweepGradient(
        colors: [Colors.white.withAlpha(0 - 255), Colors.white, Colors.white],
      ).createShader(Rect.fromCircle(center: center, radius: 150))
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke; // faqat chiziq

    canvas.drawCircle(
      center,
      130,
      paint,

      // radius
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
