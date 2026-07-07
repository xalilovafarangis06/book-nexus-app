import 'package:cosmic/core/routes/network/dio_client.dart';
import 'package:cosmic/core/routes/routes/routes.dart';
import 'package:cosmic/featurs/home/profil/login_in.dart';
import 'package:cosmic/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioClient().int();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.black)),
    
      routerConfig: Routes.router,
    );
  }
}

