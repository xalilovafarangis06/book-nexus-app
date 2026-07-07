import 'package:cosmic/core/constants/app_text_styles.dart';
import 'package:cosmic/core/widgets/app_button.dart';
import 'package:cosmic/core/widgets/genre_chip.dart';
import 'package:cosmic/featurs/home/profil/home_screen1.dart';
import 'package:cosmic/featurs/home/profil/login_in.dart';
import 'package:cosmic/featurs/post/models/presention/widgets/colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SelectGenres extends StatefulWidget {
  const SelectGenres({super.key});

  @override
  State<SelectGenres> createState() => _SelectGenresState();
}

class _SelectGenresState extends State<SelectGenres> {
  final List<String> genres = [
    "Fiction",
    "Novel",
    "Narrative",
    "Historical Fiction",
    "Non-fiction",
    "Mystery",
    "Horror",
    "Children's Literature",
    "Thriller",
    "Sci-Fi",
    "Romantic",
    "History",
    "Poetry",
    "Biography",
    "Crime",
    "Autobiography",
    "Cookbook",
  ];
  Set<String> selectedGenres = {"Fiction", "Thriller", "Sci-Fi"};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Select Genres', style: AppTextStyles.button),
            Container(
              height: 600,
              width: 450,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.gray.withValues(alpha: 0.5),
              ),
              child: Column(
                spacing: 10,
                children: [
                  Text(
                    'Select the type of book you enjoy reading.',
                    style: TextStyle(color: Color(0xffeaf4f4)),
                  ),
                  Wrap(
                    spacing: 10,
                    runSpacing: 13,
                    children: genres.map((genres) {
                      return GenreChip(
                        text: genres,
                        isSelected: selectedGenres.contains(genres),
                        onTap: () {
                          setState(() {
                            if (selectedGenres.contains(genres)) {
                              selectedGenres.remove(genres);
                            } else {
                              selectedGenres.add(genres);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  Text('Shov more', style: AppTextStyles.title),
                  AppButton(
                    text: 'Continue',
                    onPressed: () {
                      context.push('/Homescreen1');
                    },
                  ),
                  Text(
                    'Select 3 or more genres to continue',
                    style: TextStyle(color: Color(0xffeaf4f4)),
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
