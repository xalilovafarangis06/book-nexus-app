import 'package:cosmic/featurs/home/profil/account_screen.dart';
import 'package:cosmic/featurs/home/profil/add_payment_method_screen.dart';
import 'package:cosmic/featurs/home/profil/explore.dart';
import 'package:cosmic/featurs/home/profil/audio_player_screen.dart';
import 'package:cosmic/featurs/home/profil/book_read.dart';
import 'package:cosmic/featurs/home/profil/detail_page.dart';
import 'package:cosmic/featurs/home/profil/forgot_password.dart';
import 'package:cosmic/featurs/home/profil/home_scren2.dart';
import 'package:cosmic/featurs/home/profil/login_in.dart';
import 'package:cosmic/featurs/home/profil/mylibrary_screen.dart';
import 'package:cosmic/featurs/home/profil/now_playing.dart';
import 'package:cosmic/featurs/home/profil/payment_card_screen.dart';
import 'package:cosmic/featurs/home/profil/premium_plan_details_screen.dart';
import 'package:cosmic/featurs/home/profil/premium_plans.dart';
import 'package:cosmic/featurs/home/profil/profile_details_screen.dart';
import 'package:cosmic/featurs/home/profil/search_screen.dart';
import 'package:cosmic/featurs/home/profil/select_genres.dart';
import 'package:cosmic/featurs/home/profil/sign_up.dart';
import 'package:cosmic/featurs/home/profil/home_screen1.dart';

import 'package:go_router/go_router.dart';

class Routes {
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => LoginIn()),
      GoRoute(path: '/LoginIn2', builder: (context, state) => LoginIn2()),
      GoRoute(
        path: '/Forgotpasswotd',
        builder: (context, state) => ForgotPassword(),
      ),
      GoRoute(path: '/SetPassword', builder: (context, state) => SetPassword()),
      GoRoute(path: '/SignUp', builder: (context, state) => SignUp()),
      GoRoute(
        path: '/SelectGenres',
        builder: (context, state) => SelectGenres(),
      ),
      GoRoute(path: '/Homescreen1', builder: (context, state) => HomeScreen1()),
      GoRoute(path: '/Homescren2', builder: (context, state) => HomeScren2()),
      GoRoute(path: '/Detailpage', builder: (context, state) => DetailPage()),
      GoRoute(path: '/Audioplayerscreen', builder: (context, state) =>AudioPlayerScreen()),
      GoRoute(path: '/Bookread',builder: (context, state) => BookRead(),),
      GoRoute(path: '/Nowplaying',builder: (context, state) => NowPlaying(),),
      GoRoute(path: '/Explore',builder: (context, state) => Explore(),),
      GoRoute(path: '/Searchscreen',builder: (context, state) => SearchScreen(),),
GoRoute(path: '/Mylibraryscreen',builder: (context, state) => MyLibraryScreen(),),
      GoRoute(path: '/Accountscreen',builder: (context, state) => AccountScreen(),),
      GoRoute(path: '/Profiledetailsscreen',builder: (context, state) => ProfileDetailsScreen(),),
      GoRoute(path: '/Paymentcardscreen',builder: (context, state) => PaymentScreen(),),
      GoRoute(path: '/Addpaymentmethodscreen',builder: (context, state) => AddPaymentMethodScreen(),),
      GoRoute(path: '/Premiumplans',builder: (context, state) => PremiumPlans(),),
      GoRoute(path: '/Premiumplandetailsscreen',builder: (context, state) => PremiumPlanDetailsScreen(),),


    ],
  );
}
