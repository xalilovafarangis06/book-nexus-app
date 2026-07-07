import 'package:cosmic/core/constants/app_assets.dart';
import 'package:cosmic/core/constants/app_text_styles.dart';
import 'package:cosmic/core/widgets/app_button.dart';
import 'package:cosmic/core/widgets/app_text_field.dart';
import 'package:cosmic/featurs/home/profil/sign_up.dart';
import 'package:cosmic/featurs/pages/cosmic.dart';
import 'package:cosmic/featurs/post/models/presention/widgets/colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: 10,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.background,
                    ),
                  ),
                  Text('Back to Log in', style: AppTextStyles.title),
                ],
              ),
              Spacer(),
              Column(
                spacing: 30,
                children: [
                  Text('Recover Password', style: AppTextStyles.button),

                  Container(
                    padding: EdgeInsets.only(
                      top: 24,
                      right: 16,
                      bottom: 6,
                      left: 16,
                    ),
                    width: 358,
                    height: 279,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.gray.withValues(alpha: 0.9),
                    ),
                    child: Column(
                      spacing: 16,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          textAlign: TextAlign.start,
                          "Forgot your Password? Don't worry, enter your\nemail to reset your current password,",
                          style: AppTextStyles.title,
                        ),
                        AppTextField(hintText: 'Email'),
                        AppButton(
                          text: 'Sumbit',
                          onPressed: () {
                            context.push('/SetPassword');
                          },
                        ),
                        RichText(
                          text: const TextSpan(
                            text: 'Don’t have an account?',
                            style: TextStyle(color: Colors.white54),
                            children: [
                              TextSpan(
                                text: 'Sigin up',
                                style: TextStyle(color: AppColors.accentgreen),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class SetPassword extends StatefulWidget {
  const SetPassword({super.key});

  @override
  State<SetPassword> createState() => _SetPasswordState();
}

class _SetPasswordState extends State<SetPassword> {
  bool obscureNewPassword = true;
  bool obscureRetypePassword = true;
  bool isSelected = false;
  bool obscureText = true;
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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: 10,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.background,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 150),
              Text('Set Password', style: AppTextStyles.button),
              Container(
                padding: EdgeInsets.only(
                  top: 24,
                  right: 16,
                  bottom: 24,
                  left: 16,
                ),
                width: 358,
                height: 359,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.gray.withValues(alpha: 0.9),
                ),
                child: Column(
                  spacing: 16,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Transform.scale(
                      filterQuality: FilterQuality.high,
                      scale: 1.4,
                      child: Checkbox(
                        shape: const CircleBorder(),
                        hoverColor: Colors.white,
                        focusColor: Colors.white,
                        checkColor: AppColors.background,
                        value: isSelected,
                        onChanged: (value) {
                          setState(() {
                            isSelected = value!;
                          });
                        },
                      ),
                    ),
                    Text("Code verified", style: AppTextStyles.title),
                    AppTextField(
                      hintText: 'Enter new password',
                      obscureText: obscureNewPassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscureNewPassword = !obscureNewPassword;
                          });
                        },
                        icon: Icon(
                          obscureNewPassword? Icons.visibility_off : Icons.visibility,
                        ),
                      ),
                    ),
                    AppTextField(
                      hintText: 'Re-type new password',
                      obscureText:obscureRetypePassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscureRetypePassword = !obscureRetypePassword;
                          });
                        },
                        icon: Icon(
                        obscureRetypePassword ? Icons.visibility_off : Icons.visibility,
                        ),
                      ),
                    ),
                    Text("At-least 8 characters", style: AppTextStyles.title),

                    AppButton(
                      text: 'Set Password',
                      
                      onPressed: () {
                        context.push('/SignUp');
                      },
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
