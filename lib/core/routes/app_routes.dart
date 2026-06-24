import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:udhari/features/about/presentation/page/about_dev.dart';
import 'package:udhari/features/amount/binding/amount_binding.dart';
import 'package:udhari/features/amount/precentation/page/amount_page.dart';
import 'package:udhari/features/home/binding/home_binding.dart';
import 'package:udhari/features/home/presentation/page/home_page.dart';
import 'package:udhari/features/individualDetail/binding/individual_binding.dart';
import 'package:udhari/features/individualDetail/presentation/page/individual_detail.dart';
import 'package:udhari/features/privacyPolicy/binding/privacy_policy_binding.dart';
import 'package:udhari/features/splash/binding/splash_binding.dart';
import 'package:udhari/features/splash/presentation/page/splash_page.dart';

import '../../features/privacyPolicy/presentation/page/privacy_policy.dart';

class AppRoutes {
  static const splash = "/";
  static const home = "/home";
  static const about = '/about';
  static const privacy = '/privacy';
  static const amountPage = "/amountPage";
  static const individualDetailPage = "/individualDetailPage";
  static const realTimeDataBase = "/realTimeDataBase";

  static List<GetPage> pages = [
    GetPage(
      name: splash,
      page: () => SplashPage(),
      binding: SplashBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: home,
      page: () => HomePage(),
      binding: HomeBinding(),
      transition: Transition.size,
    ),
    GetPage(
      name: AppRoutes.about,
      page: () => AboutDev(),
      transition: Transition.size,
    ),
    GetPage(
      name: AppRoutes.privacy,
      page: () => PrivacyPolicy(),
      binding: PrivacyPolicyBinding(),
      transition: Transition.size,
    ),
    GetPage(
      name: amountPage,
      page: () => AmountPage(),
      binding: AmountBinding(),
      transition: Transition.size,
    ),
    GetPage(
      name: individualDetailPage,
      page: () => IndividualDetail(),
      binding: IndividualBinding(),
      transition: Transition.size,
    ),
  ];
}
