import 'package:cosmic/featurs/pages/innerpage_secceren.dart';
import 'package:flutter/material.dart';

class HomeSecceren extends StatefulWidget {
  const HomeSecceren({super.key});

  @override
  State<HomeSecceren> createState() => _HomeSeccerenState();
}

class _HomeSeccerenState extends State<HomeSecceren> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/cosmic.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            spacing: 20,
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                          Icons.menu,
                          size: 40,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Milky Way',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        Text(
                          'Solar System',
                          style: TextStyle(
                            color: Color(0xffffffff),
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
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
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => InnerpageSecceren(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.person_2_sharp,
                          size: 40,
                          color: Color(0xffffffff),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 16,
                  ),
                  child: Row(
                    spacing: 16,
                    children: [
                      PlanetButton(
                        name: 'Mercury',
                        image: 'assets/images/planet (1).png',
                      ),
                      PlanetButton(
                        name: 'Venus',
                        image: 'assets/images/planet (2).png',
                      ),
                      PlanetButton(
                        name: 'Earth',
                        image: 'assets/images/planet (4).png',
                      ),
                      PlanetButton(
                        name: 'Mars',
                        image: 'assets/images/planet (3).png',
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 219,
                width: 427,
                decoration: BoxDecoration(
                  color: const Color(0xff091522).withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 5,
                  ),
                  child: Column(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Planet of the day',
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image(
                            image: AssetImage('assets/images/planet (2).png'),
                            height: 50,
                            width: 50,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Mars',
                                style: TextStyle(
                                  color: Color(0xff11Dce8),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                textAlign: TextAlign.justify,
                                'Mars is the fourth planet from the Sun and the\n second-smallest planet\n in the Solar System, only being larger\n than Mercury. In the English\n language, Mars is named for the\n Roman god of war.',
                                style: TextStyle(
                                  color: Color(0xffffffff),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Details',
                            style: TextStyle(color: Color(0xffffffff)),
                          ),
                          Icon(
                            Icons.arrow_right_rounded,
                            color: Color(0xff11DCE8),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 319,
                width: 427,
                decoration: BoxDecoration(
                  color: Color(0xff091522).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 16,
                  ),
                  child: Column(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Solar System',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xffffffff),
                        ),
                      ),
                      Text(
                        textAlign: TextAlign.left,
                        'The Solar System[c] is the gravitationally bound \nsystem of the Sun and the objects that orbit it. It\n formed 4.6 billion years ago from the gravitational\n collapse of a giant interstellar molecular cloud.\n The vast majority (99.86%) of the system\'s mass \nis in the Sun, with most of the remaining mass \ncontained in the planet Jupiter. The four inner \nsystem planets—Mercury, Venus, Earth and Mars\n—are terrestrial planets, being composed \nprimarily of rock and metal. The four giant planets\n of the outer system are substantially larger and\n more massive than the terrestrials. ',
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 70,
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  color: const Color(0xff091522).withValues(alpha: 0.5),
                ),
                child: BottomNavigationBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: Colors.black,
                  unselectedItemColor: Colors.white,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.language),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.favorite),
                      label: 'Favorite',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.more_horiz),
                      label: 'More',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PlanetButton extends StatelessWidget {
  final String name;
  final String image;

  const PlanetButton({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 120,

      decoration: BoxDecoration(
        color: const Color(0xff091522).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 50, width: 50),
          const SizedBox(width: 10),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
