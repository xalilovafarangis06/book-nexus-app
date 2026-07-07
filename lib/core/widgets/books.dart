import 'package:cosmic/core/constants/app_assets.dart';
import 'package:flutter/material.dart';

class Books extends StatefulWidget {
  const Books({super.key});

  @override
  State<Books> createState() => _BooksState();
}

class _BooksState extends State<Books> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        height: 190,
        width: 480,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xff2d3047),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Get unlimited access to\n books in just ',
                    style: TextStyle(
                      color: Color(0xffeaf4f4),
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '\$9.99',
                    style: TextStyle(
                      color: Color(0xff00e676), // yashil rang
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '*Terms & conditions apply',
                    style: TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 160,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 0,
                      bottom: 0,

                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(6),
                        child: Image(
                          image: AssetImage(AppAssets.mark2),
                          height: 110,
                          width: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 50,
                      top: 0,

                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(6),
                        child: Image(
                          image: AssetImage(AppAssets.royan2),
                          height: 100,
                          width: 75,
                          fit: BoxFit.cover,
                        ),
                      ),
                      ),
                      Positioned(
                        left: 10,
                        child: ClipRRect(
                          child: Image(
                            image: AssetImage(AppAssets.mechil2),
                            height: 65,
                            width: 65,
                          ),
                        ),
                      ),
                    
                    Positioned(
                      right:0,
                      top: 0,
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(6),
                        child: Image(
                          image: AssetImage(AppAssets.royan2),
                          height: 65,
                          width: 65,fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
