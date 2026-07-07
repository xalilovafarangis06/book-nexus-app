import 'package:cosmic/core/widgets/book_card.dart';
import 'package:cosmic/featurs/home/profil/home_scren2.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShowAll extends StatelessWidget {
  final String title;
  final List<BookCard> books;
  const ShowAll({super.key, required this.title, required this.books});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5,
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Text(
                    'Show all',
                    style: TextStyle(color: Colors.greenAccent, fontSize: 14),
                  ),
                  InkWell(
                    onTap: () {
                      context.push('/HomeScren2');
                    },
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color: Colors.greenAccent,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          height: 230,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 8),
            itemCount: books.length,
            itemBuilder: (context, index) => books[index],
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
