import 'package:flutter/material.dart';
import 'package:progress_indicator/progress_indicator.dart';

class ProfileSecceren extends StatefulWidget {
  const ProfileSecceren({super.key});

  @override
  State<ProfileSecceren> createState() => _ProfileSeccerenState();
}

class _ProfileSeccerenState extends State<ProfileSecceren> {
  bool isOn = false;
  bool isChecked = false;
  bool notifications = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/cosmic.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(28),
                          bottomRight: Radius.circular(28),
                        ),
                        color: Colors.black.withValues(alpha: 0.5),
                      ),
                      child: Row(
                        spacing: 100,
                        children: [
                          Icon(
                            Icons.keyboard_arrow_left,
                            color: Colors.white,
                            size: 40,
                          ),
                          Text(
                            "My  Profile",
                            style: TextStyle(color: Colors.white, fontSize: 22),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Container(
                height: 112,
                width: 427,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),

                  color: Colors.black.withValues(alpha: 0.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Stack(
                    children: [
                      Row(
                        spacing: 10,
                        children: [
                          ClipRect(
                            child: Image(
                              image: AssetImage('assets/images/profil.png'),
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              text: 'Arthur Dent\n',
                              style: TextStyle(
                                color: Color(0XFFFFFFFF),
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                height: 1.51,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Space adventurer',
                                  style: TextStyle(
                                    color: Color(0xffffffff),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Positioned(
                            bottom: 2,
                            child: Icon(Icons.edit, color: Color(0xffffffff)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Container(
                height: 570,
                width: 420,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  color: Color(0xff091522).withValues(alpha: 0.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 24.0,
                    bottom: 48.0,
                    left: 24,
                    right: 48,
                  ),
                  child: Column(
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Switch(
                            activeThumbColor: Color(0xff11dceb),
                            inactiveThumbColor: Color(0xff091522),
                            value: isOn,
                            onChanged: (value) {
                              setState(() {
                                isOn = value;
                              });
                            },
                          ),
                          Text(
                            'Show planetary progress',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffffffff),
                            ),
                          ),
                        ],
                      ),
                      Stack(
                        alignment: AlignmentGeometry.center,
                        children: [
                          SizedBox(
                            height: 360,
                            width: 360,
                            child: CircularProgress(
                              percentage: 87.1,
                              color: Color(0xff00e5e5),
                              backColor: Colors.black54.withValues(alpha: 0.5),
                              gradient: LinearGradient(
                                colors: [Color(0xff00e5e5), Color(0xffe961ff)],
                              ),
                              showPercentage: true,
                              stroke: 15,
                              round: false,
                            ),
                          ),
                          Positioned(
                            top: 80,
                            child: Text(
                              'Personal\nprogress',
                              style: TextStyle(
                                color: Color(0XFFFFFFFF),
                                fontSize: 21,
                                fontWeight: FontWeight.w700,
                                height: 1.51,
                              ),
                            ),
                          ),

                          Text(
                            '80.1%',
                            style: TextStyle(
                              fontSize: 64,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff859af4),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.5,
                            child: Checkbox(
                              activeColor: Colors.black,
                              checkColor: Color(0xff11dce8),
                              value: isChecked,
                              onChanged: (value) {
                                setState(() {
                                  isChecked = value!;
                                });
                              },
                            ),
                          ),
                          Text(
                            'Show me in Planet Rating',
                            style: TextStyle(
                              color: Color(0xffffffff),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.5,
                            child: Checkbox(
                              activeColor: Colors.black,
                              checkColor: Color(0xff11dce8),
                              value: notifications,
                              onChanged: (value) {
                                setState(() {
                                  notifications = value!;
                                });
                              },
                            ),
                          ),
                          Text(
                            'Notifications',
                            style: TextStyle(
                              color: Color(0xffffffff),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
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
        colors: [
          Colors.blue.withAlpha(0 - 255),
          Colors.pinkAccent,
          Colors.blueAccent.withGreen(4),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: 160))
      ..strokeWidth = 14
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
