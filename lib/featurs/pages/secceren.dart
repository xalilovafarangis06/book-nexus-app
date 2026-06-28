import 'package:cosmic/featurs/pages/profile_secceren.dart';
import 'package:flutter/material.dart';

class Secceren extends StatefulWidget {
  const Secceren({super.key});

  @override
  State<Secceren> createState() => _SeccerenState();
}

class _SeccerenState extends State<Secceren> {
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
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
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
                    Text(
                      'Favourites',
                      style: TextStyle(
                        color: Color(0xffffffff),
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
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
                              builder: (context) => ProfileSecceren(),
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
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  spacing: 16,
                  children: [
                    PlanetCard(
                      image: 'assets/images/planet (2).png',
                      name: 'Mercury',
                      description:
                          'Mercury is the smallest planet in the\n Solar System and the closest to the \nSun.',
                    ),
                    PlanetCard(
                      image: 'assets/images/planet (2).png',
                      name: 'Venus',
                      description:
                          'Venus is the second planet from the\n Sun and is Earth\'s closest planetary \nneighbor.',
                    ),
                    PlanetCard(
                      image: 'assets/images/planet (1).png',
                      name: 'Earth',
                      description:
                          'Earth is an ellipsoid with a\n circumference of about 40,000 km.\n It is the densest planet in the Solar\n System.',
                    ),
                    PlanetCard(
                      image: 'assets/images/planet.png',
                      name: 'Mars',
                      description:
                          'Mars is the fourth planet from the\n Sun and the second-smallest planet\n in the Solar System',
                    ),
                  ],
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

class PlanetCard extends StatelessWidget {
  final String image;
  final String name;
  final String description;
  final VoidCallback? onTapFavorite;
  final VoidCallback? onTapDetails;

  const PlanetCard({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    this.onTapFavorite,
    this.onTapDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xff091522).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16),
        child: Row(
          children: [
            Image.asset(image),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xff11DCE8),
                        ),
                      ),
                      IconButton(
                        onPressed: onTapFavorite,
                        icon: const Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    description,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: onTapDetails,
                        child: const Row(
                          children: [
                            Text(
                              'Details',
                              style: TextStyle(color: Colors.white),
                            ),
                            Icon(
                              Icons.arrow_right_rounded,
                              color: Color(0xff11DCE8),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

