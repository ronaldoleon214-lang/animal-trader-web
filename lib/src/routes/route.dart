import 'package:flutter/material.dart';

import 'package:at_animal_trader/src/bloc/check_auth_screen.dart';
import 'package:at_animal_trader/src/pages/search_page.dart';
import 'package:at_animal_trader/src/pages/onsale.dart';
import 'package:at_animal_trader/src/pages/home_page.dart';
import 'package:at_animal_trader/src/layout/layout.dart';
import 'package:at_animal_trader/src/pages/auth/login.dart';
import 'package:at_animal_trader/src/pages/auth/sign_up.dart';
import 'package:at_animal_trader/src/pages/auth/recover_password.dart';
import 'package:at_animal_trader/src/pages/profile/setting.dart';
import 'package:at_animal_trader/src/pages/subscriptions.dart';
import 'package:at_animal_trader/src/pages/profile/change_password.dart';
import 'package:at_animal_trader/src/pages/ranching/ranching_profile.dart';
import 'package:at_animal_trader/src/pages/auth/term_conditions.dart';
import 'package:at_animal_trader/src/pages/profile/help_center.dart';
import 'package:at_animal_trader/src/pages/profile/questions.dart';
import 'package:at_animal_trader/src/pages/profile/profile_page.dart';
import 'package:at_animal_trader/src/pages/ranching/ranching_view.dart';
import 'package:at_animal_trader/src/pages/razas.dart';
import 'package:at_animal_trader/src/pages/buy_page.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    '/checkauth': (_) => CheckAuthScreen(),
    '/login': (_) => Login(),
    '/': (_) => LayoutPage(),
    '/home': (_) => HomePage(),
    '/onsale': (_) => OnSalePage(),
    '/signup': (_) => SignUp(),
    '/reset': (_) => RecoverPassword(),
    '/profile': (_) => ProfilePage(),
    '/search': (_) => SearchPage(),
    '/setting': (_) => SettingPage(),
    '/subscription': (_) => SubscriptionsPage(),
    '/cpassword': (_) => ChangePassword(),
    '/ranchingp': (_) => RanchingProfile(),
    '/help': (_) => HelpCenter(),
    '/termcond': (_) => TermConditions(),
    '/questions': (_) => Questions(),
    '/rview': (_) => RanchingView(),
    '/razas': (_) => RazasAddPage(),
    '/buy': (_) => BuyPage(),
  };
}
