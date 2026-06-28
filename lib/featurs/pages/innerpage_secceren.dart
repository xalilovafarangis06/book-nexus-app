import 'package:cosmic/featurs/pages/secceren.dart';
import 'package:flutter/material.dart';

class InnerpageSecceren extends StatefulWidget {
  const InnerpageSecceren({super.key});

  @override
  State<InnerpageSecceren> createState() => _InnerpageSeccerenState();
}

class _InnerpageSeccerenState extends State<InnerpageSecceren> {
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border(
                        top: BorderSide(color: Colors.black, width: 2),
                        bottom: BorderSide(color: Colors.black, width: 2),
                        left: BorderSide(color: Colors.black, width: 2),
                        right: BorderSide(color: Colors.black, width: 2),
                      ),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 30,
                        color: Color(0xffffffff),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.grey,
                      shape: CircleBorder(side: BorderSide(color: Colors.red)),
                    ),
                    icon: const Icon(
                      Icons.favorite_border,
                      size: 30,
                      color: Color(0xffffffff),
                    ),
                  ),
                ],
              ),
            ),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                    color: Colors.black54.withValues(alpha: 0.5),
                  ),
                  child: Column(
                    spacing: 30,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 70,),
                      Text(
                        textAlign: TextAlign.center,
                        'Earth',
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              InfoColumn(
                                icon: Icons.person,
                                title: 'Mass \n(10 kg)',
                                value: '5.97',
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              InfoColumn(
                                icon: Icons.explore,
                                title: 'Gravity\n (m/s2)',
                                value: '9.8',
                              ),
                            ],
                          ),
                          Column(
                            spacing: 20,
                            children: [
                              InfoColumn(
                                icon: Icons.wb_sunny_outlined,
                                title: 'Day\n(hours)',
                                value: '24',
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              InfoColumn(
                                icon: Icons.rocket_launch,
                                title: 'Ese. Velocity\n(km/s)',
                                value: '11.2',
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              InfoColumn(
                                icon: Icons.thermostat,
                                title: 'Mean\nTemp(C)',
                                value: '15',
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              InfoColumn(
                                icon: Icons.straighten,
                                title: 'Distance from\nSun (106 km)',
                                value: '5.97',
                              ),
                            ],
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Secceren()),
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Secceren(),
                              ),
                            );
                          },
                          child: Container(
                            height: 55,
                            width: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: const LinearGradient(
                                colors: [Color(0xffD946Ef), Color(0xff22D3EE)],
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                'Visit',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: -70,
                  child: Image(
                    height: 150,
                    width: 150,
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/planet (5).png'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class InfoColumn extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoColumn({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xffffffff), size: 40),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xffffffff), fontSize: 10),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xffffffff),
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
