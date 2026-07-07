import 'package:cosmic/core/constants/app_colors.dart';
import 'package:cosmic/core/constants/app_text_styles.dart';
import 'package:cosmic/core/widgets/book_card.dart' show BookCard;
import 'package:cosmic/core/widgets/search_bar_field.dart';
import 'package:cosmic/core/widgets/show_all.dart' show ShowAll;
import 'package:cosmic/core/widgets/ust_chips.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              InkWell(
                onTap: () {
                  context.push('/Searchscreen');
                },
                child: Text('Explore', style: AppTextStyles.button),
              ),
              Divider(
                height: 2,
                endIndent: 378,
                thickness: 5,
                color: Colors.white,
              ),
              SizedBox(height: 25),

              SearchBarField(),
              SizedBox(height: 16),

              Text('Topics', style: AppTextStyles.button),
              SizedBox(height: 16),
              UstChips(),
              SizedBox(height: 16),

              ShowAll(
                title: 'Fiction',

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
