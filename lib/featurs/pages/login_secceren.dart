import 'package:cosmic/featurs/pages/home_secceren.dart';
import 'package:flutter/material.dart';

class LoginSecceren extends StatefulWidget {
  const LoginSecceren({super.key});

  @override
  State<LoginSecceren> createState() => _LoginSeccerenState();
}

class _LoginSeccerenState extends State<LoginSecceren> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/cosmic.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50),
              Image(image: AssetImage("assets/images/logo.png")),
              SizedBox(height: 100),
              Container(
                width: double.infinity,
                height: 700,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(50.0),
                  child: Column(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sigin In",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      CustomTextField(hintText: 'Email'),
                      CustomTextField(hintText: 'Password'),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          foregroundColor: Color(0xFF11DCE8),
                        ),
                        child: Text('Forgot Password?'),
                      ),
                      InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomeSecceren(),
                          ),
                        ),
                        child: Container(
                          height: 55,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            gradient: const LinearGradient(
                              colors: [Color(0xffD946Ef), Color(0xff22D3EE)],
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'Sigin In',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 130,
                            height: 0.7,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade600,
                            ),
                          ),
                          Text(
                            'or sign in using',
                            style: TextStyle(color: Color(0xff11DCE8)),
                          ),
                          Container(
                            width: 130,
                            height: 0.7,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.black54,
                            child: Image(
                              image: AssetImage("assets/images/Vector (2).png"),
                            ),
                          ),

                          SizedBox(width: 15),

                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.black54,
                            child: Icon(
                              Icons.facebook,
                              color: Color(0xff4267B2),
                              size: 40,
                            ),
                          ),

                          SizedBox(width: 15),

                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.black54,
                            child: Image(
                              image: AssetImage('assets/images/Vector.png'),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Don't have an account?",
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                                TextSpan(
                                  text: 'Sign Un',
                                  style: TextStyle(
                                    color: Colors.cyan,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String hintText;
  final bool obscureText;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      cursorColor: Colors.cyan,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF091522),
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.white70),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(44),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(44),
          borderSide: const BorderSide(color: Colors.white24),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(44),
          borderSide: const BorderSide(color: Colors.cyan, width: 2),
        ),
      ),
    );
  }
}
