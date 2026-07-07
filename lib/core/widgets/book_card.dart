import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String author;
  final String duration;
  final String views;
  const BookCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.author,
    required this.duration,
    required this.views,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: 150,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(8),
            child: Image.asset(
              image,
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(height: 4),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey.shade200,
              fontSize: 11,
              
              
            ),
          ),
          
          Row(spacing: 4,
            
            children: [
              Icon(Icons.headphones, size: 16, color: Colors.white54),
              SizedBox(height: 4),
              Text(
                duration,
                style: TextStyle(color: Colors.white54, fontSize: 11),
              ),
              SizedBox(width:  15),
              
              Icon(
                Icons.remove_red_eye_rounded,
                size: 12,
                color: Colors.white54,
              ),
              SizedBox(height: 4),
              Text(
                views,
                style: TextStyle(color: Colors.white54, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
