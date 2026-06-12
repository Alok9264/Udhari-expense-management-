import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:udhari/features/amount/binding/amount_binding.dart';
import 'package:udhari/features/amount/precentation/page/amount_page.dart';
import 'package:udhari/features/googleSignIn/google_sign_in.dart';
import 'package:udhari/features/googleSignIn/google_sign_in_binding.dart';
import 'package:udhari/features/home/binding/home_binding.dart';
import 'package:udhari/features/home/presentation/page/home_page.dart';
import 'package:udhari/features/individualDetail/binding/individual_binding.dart';
import 'package:udhari/features/individualDetail/presentation/page/individual_detail.dart';
import 'package:udhari/features/realTimeDatabase/binding/rtd_binding.dart';
import 'package:udhari/features/realTimeDatabase/presentation/page/rtd_page.dart';
import 'package:udhari/features/splash/binding/splash_binding.dart';
import 'package:udhari/features/splash/presentation/page/splash_page.dart';

class AppRoutes {
  static const splash = "/";
  static const googleLogin = "/googleLogin";
  static const home = "/home";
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
      name: googleLogin,
      page: () => GoogleSignIn(),
      binding: GoogleSignInBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: home,
      page: () => HomePage(),
      binding: HomeBinding(),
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
    GetPage(
      name: realTimeDataBase,
      page: () => RtdPage(),
      binding: RtdBinding(),
      transition: Transition.cupertino,
    ),
  ];
}
