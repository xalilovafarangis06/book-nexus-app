import 'package:cosmic/core/constants/app_assets.dart';
import 'package:cosmic/core/constants/app_text_styles.dart';
import 'package:cosmic/core/widgets/app_button.dart';
import 'package:cosmic/core/widgets/app_text_field.dart';
import 'package:cosmic/featurs/home/profil/forgot_password.dart';
import 'package:cosmic/featurs/post/models/presention/widgets/colors.dart';
import 'package:flutter/material.dart';

class LoginIn extends StatefulWidget {
  const LoginIn({super.key});

  @override
  State<LoginIn> createState() => _LoginInState();
}

class _LoginInState extends State<LoginIn> {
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
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        
          children: [
            SizedBox(height: 100,),
            Text('Login in', style: AppTextStyles.button),

            Container(
              padding: EdgeInsets.only(
                top: 24,
                right: 16,
                bottom: 24,
                left: 32,
              ),
              height: 499,
              width: 450,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.gray.withValues(alpha: 0.5),
              ),
              child: Column(
                spacing: 16,
                children: [
                  AppTextField(hintText: 'Email'),
                  AppButton(
                    text: 'Continue',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ForgotPassword(),
                        ),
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
                  socialButton(
                    image: AppAssets.fecebook,
                    text: "Login with Facebook",
                  ),
                  socialButton(
                    image:AppAssets.google ,
                    text: "Login with Facebook",
                  ),
                  socialButton(
                    image:AppAssets.apple,
                     text:  "Login with Facebook"),
                  RichText(
                    text: const TextSpan(
                      text: 'Don’t have an account?',
                      style: TextStyle(color: Color(0xffeaf4f4)),
                      children: [
                        
                        TextSpan(
                          text: 'Sigin up',
                          style: TextStyle(color: AppColors.accentgreen,fontSize: 16),
                        ),
                      ],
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

Widget socialButton({required String image, required String text}) {
  return SizedBox(
    height: 48,
    width: double.infinity,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.gray,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8),
        ),
      ),
      onPressed: () {},
      child: Row(
        children: [
        Image(image: AssetImage(image)),
          const SizedBox(width: 60),
          Text(text, style: AppTextStyles.body),
        ],
      ),
    ),
  );
}

class LoginIn2 extends StatefulWidget {
  const LoginIn2({super.key});

  @override
  State<LoginIn2> createState() => _LoginIn2State();
}

class _LoginIn2State extends State<LoginIn2> {
  bool isSelected = true;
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
        child: Center(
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
                height: 287,
                width: 358,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.gray.withValues(alpha: 0.5),
                ),
                child: Column(
                  spacing: 16,
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundImage: AssetImage(AppAssets.profile),
                      ),
                      title: Text('John Deo', style: AppTextStyles.title),
                      subtitle: Text(
                        'john doe@gmail.com',
                        style: AppTextStyles.body,
                      ),
                      trailing: Checkbox(splashRadius: 20,
                        value: isSelected,
                        onChanged: (value) {
                          setState(() {
                            isSelected = value!;
                          });
                        },
                      ),
                    ),
                    AppTextField(hintText: 'password', obscureText: true),
                    AppButton(
                      text: 'Continue',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SetPassword(),
                          ),
                        );
                      },
                    ),
                    Text('Forgot password?', style: AppTextStyles.title),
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
