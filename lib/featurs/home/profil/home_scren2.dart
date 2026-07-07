import 'dart:ui';

import 'package:cosmic/core/constants/app_assets.dart';
import 'package:cosmic/core/constants/app_text_styles.dart';
import 'package:cosmic/core/widgets/book_card.dart';
import 'package:cosmic/core/widgets/kartochka.dart';
import 'package:cosmic/core/widgets/show_all.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScren2 extends StatefulWidget {
  const HomeScren2({super.key});

  @override
  State<HomeScren2> createState() => _HomeScren2State();
}

class _HomeScren2State extends State<HomeScren2> {
  final List<Map<String, dynamic>> carta = [
    {
      'title':
          'And when it was\ntime to go, the\ntime was no\nmore in control..',
      'image': AppAssets.mark2,
    },
    {
      'title': 'Life is like a time \nmachine, it takes\nyou to future',
      'image': AppAssets.mechil2,
    },
    {
      'title': 'Creativity is the \nmachine, it takes\nyou to future',
      'image': AppAssets.royan2,
    },
  ];
  int selected = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      drawerScrimColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        titleSpacing: 15,
        title: Text('Good Afternoon', style: AppTextStyles.button),
        actions: [
          InkWell(
            onTap: () {
              context.push('/Detailpage');
            },
            child: Icon(Icons.menu_open, size: 30, color: Colors.white),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 220,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: carta.length,
                  itemBuilder: (context, index) {
                    final item = carta[index];
                    return Kartochka(
                      item['title'],
                      item['image'],

                      const Color(0xfffacc70),
                      const Color(0xff313333),
                    );
                  },
                ),
              ),
              Text('Continue playing', style: AppTextStyles.button),
              Image.asset(
                AppAssets.rasm3,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 15),
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: Image(
                  width: 470,
                  image: AssetImage(AppAssets.rasm),
                  fit: BoxFit.cover,
                ),
              ),

              ShowAll(
                title: 'Trending',

                books: [
                  BookCard(
                    author: 'Mark mcallister',
                    duration: '5m',
                    image: 'assets/images/mark2.png',
                    title: 'The good guy',
                    subtitle: 'Mark mcallister',
                    views: '8m',
                  ),
                  BookCard(
                    image: 'assets/images/royan2.png',
                    title: 'Futurame',
                    subtitle: 'Michael Douglas jr.',
                    author: "Michael Douglas Jr.",
                    duration: '15m',
                    views: '9m',
                  ),
                  BookCard(
                    image: 'assets/images/mechil2.png',
                    title: "Explore your cre...",
                    subtitle: 'Michael Douglas jr.',
                    author: 'Royryan Mercdo',
                    duration: '15m',
                    views: '15,',
                  ),
                  BookCard(
                    author: 'Mark mcallister',
                    duration: '5m',
                    image: 'assets/images/mark2.png',
                    title: 'The good guy',
                    subtitle: 'Mark mcallister',
                    views: '8m',
                  ),
                ],
              ),
              ShowAll(
                title: 'Trending',
                books: [
                  BookCard(
                    author: 'Mark mcallister',
                    duration: '5m',
                    image: 'assets/images/mark2.png',
                    title: 'The good guy',
                    subtitle: 'Neil Gaiman',
                    views: '8m',
                  ),
                  BookCard(
                    image: 'assets/images/royan2.png',
                    title: 'Futurame',
                    subtitle: 'Royryan Mercado',
                    author: "Michael Douglas Jr.",
                    duration: '15m',
                    views: '9m',
                  ),
                  BookCard(
                    image: 'assets/images/mechil2.png',
                    title: "Explore your cre...",
                    subtitle: 'Michael Douglas jr.',
                    author: 'Royryan Mercdo',
                    duration: '15m',
                    views: '15,',
                  ),
                  BookCard(
                    author: 'Mark mcallister',
                    duration: '5m',
                    image: 'assets/images/mark2.png',
                    title: 'The good guy',
                    subtitle: 'Mark mcallister',
                    views: '8m',
                  ),
                ],
              ),
              ShowAll(
                title: '5-Minutes read',
                books: [
                  BookCard(
                    author: 'Mark mcallister',
                    duration: '5m',
                    image: 'assets/images/mark2.png',
                    title: 'The good guy',
                    subtitle: 'Mark mcallister',
                    views: '8m',
                  ),

                  BookCard(
                    image: 'assets/images/royan2.png',
                    title: 'Futurame',
                    subtitle: 'Royryan Mercado',
                    author: "Michael Douglas Jr.",
                    duration: '15m',
                    views: '9m',
                  ),

                  BookCard(
                    image: 'assets/images/mechil2.png',
                    title: "Explore your cre...",
                    subtitle: 'Michael Douglas jr.',
                    author: 'Royryan Mercdo',
                    duration: '15m',
                    views: '15,',
                  ),
                  BookCard(
                    author: 'Mark mcallister',
                    duration: '5m',
                    image: 'assets/images/mark2.png',
                    title: 'The good guy',
                    subtitle: 'Mark mcallister',
                    views: '8m',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: true,
        selectedFontSize: 20,
        unselectedFontSize: 10,

        unselectedItemColor: Colors.white,
        fixedColor: Colors.white,
        backgroundColor: Colors.black.withValues(alpha: .5),
        onTap: (value) {
          setState(() {
            selected = value;
          });
        },
        currentIndex: selected,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_music_sharp),
            label: 'Library',
          ),
        ],
      ),
    );
  }
}
