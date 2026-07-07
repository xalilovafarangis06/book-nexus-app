import 'package:cosmic/core/constants/app_assets.dart';
import 'package:cosmic/core/constants/app_text_styles.dart';
import 'package:cosmic/core/widgets/book_card.dart';
import 'package:cosmic/core/widgets/builder_lest.dart';
import 'package:cosmic/core/widgets/show_all.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  final List<String> pages = ['/HomeScreen', '/HomeScreen1'];
  int selected = 0;

  final authhor = [
    BuilderLest(image: AppAssets.mark, name: 'Royryan Merc...'),
    BuilderLest(image: AppAssets.mechial, name: 'Neil Gaiman'),
    BuilderLest(image: AppAssets.neilon, name: 'Mark mcallister'),
    BuilderLest(image: AppAssets.royan, name: 'Michael Doug...'),
    BuilderLest(image: AppAssets.mark, name: 'Royryan Merc...'),
  ];

  final List<Map<String, dynamic>> categoris = [
    {
      "icon": Icons.local_fire_department_outlined,
      "title": "Trending",
      "selected": true,
    },
    {
      "icon": Icons.menu_book_outlined,
      "title": '5-Minutes Read',
      'selected': false,
    },
    {
      'icon': Icons.headphones_outlined,
      'title': 'Quick Listen',
      'selected': false,
    },
    {
      'icon': Icons.save,
      'title': 'Saved Books',
      'selected': false,
    },
    {
      'icon': Icons.safety_check,
      'title': 'In Progress',
      'selected': false,
    },
    {
      'icon': Icons.check_box,
      'title': 'Complated',
      'selected': false,
    },
    
  ];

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
              context.push('/Homescren2');
            },
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(AppAssets.profile),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16),
          child: Column(
            children: [
              SizedBox(
                height: 130,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: authhor.length,
                  separatorBuilder: (context, index) => SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final authors = authhor[index];
                    return authors;
                  },
                ),
              ),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoris.length,
                  padding: const EdgeInsets.only(right: 10),
                  separatorBuilder: (context, index) => SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final categoey = categoris[index];
                    final selected = categoey['selected'] as bool;
                    final icon = categoey['icon'] as IconData;
                    final title = categoey['title'] as String;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          for (var c in categoris) {
                            c['selected'] = false;
                          }
                          categoey['selected'] = true;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFFDCFCE7)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: selected
                                ? Colors.transparent
                                : Colors.white24,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              icon,
                              size: 16,
                              color: selected ? Colors.black : Colors.white,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              title,
                              style: TextStyle(
                                color: selected ? Colors.black : Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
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
    );
  }
}
