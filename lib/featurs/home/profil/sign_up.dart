import 'package:cosmic/core/constants/app_assets.dart';
import 'package:cosmic/core/constants/app_text_styles.dart';
import 'package:cosmic/core/widgets/app_button.dart';
import 'package:cosmic/core/widgets/app_text_field.dart';
import 'package:cosmic/featurs/home/profil/login_in.dart';
import 'package:cosmic/featurs/home/profil/select_genres.dart';
import 'package:cosmic/featurs/post/models/presention/widgets/colors.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool parolQayd = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.qoraodam),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text('Login in', style: AppTextStyles.button),

            Container(
              padding: EdgeInsets.only(
                top: 24,
                right: 16,
                bottom: 24,
                left: 32,
              ),
              height: 499,
              width: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.gray.withValues(alpha: 0.5),
              ),
              child: Column(
                spacing: 16,
                children: [
                  Text(
                    'Looks like you don t have an account.\n Lets create a new account for you',style: TextStyle(color: Color(0xffeaf4f4)),
                  ),
                  AppTextField(hintText: 'Name'),
                  AppTextField(hintText: 'email'),
                  AppTextField(hintText: 'Password', obscureText: parolQayd,suffixIcon:  IconButton(
                        onPressed: () {
                          setState(() {
                            parolQayd = !parolQayd;
                          });
                        },
                        icon: Icon(
                        parolQayd ? Icons.visibility_off : Icons.visibility,
                        ),
                      ),  ),
                  RichText(
                    text: const TextSpan(
                      text: 'By seleecting Create Account below. I agree to\n',
                      style: TextStyle(color: Colors.white),
                      children: [
                        TextSpan(
                          text: 'Terms of Service & Privacy Policy',
                          style: TextStyle(color: AppColors.background),
                        ),
                      ],
                    ),
                  ),

                  AppButton(
                    text: 'Create Account',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SelectGenres()),
                      );
                    },
                  ),
                  Text('Forgot password?', style: AppTextStyles.title),
                  Row(
                    children: const [
                      Expanded(child: Divider(color: Colors.white24)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          "Or",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.white24)),
                    ],
                  ),

                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginIn2()),
                      );
                    },
                    child: RichText(
                      text: const TextSpan(
                        text: 'Don’t have an account?',
                        style: TextStyle(color: AppColors.background),
                        children: [
                          TextSpan(
                            text: 'Sigin up',
                            style: TextStyle(color: AppColors.accentgreen),
                          ),
                        ],
                      ),
                    ),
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
