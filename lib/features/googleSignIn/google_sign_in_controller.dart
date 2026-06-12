import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:udhari/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/routes/app_routes.dart';

class GoogleSignInController extends GetxController {
  @override
  void onInit() {
    _navigate();
    super.onInit();
  }

  Future<void> _navigate() async {
    await GoogleSignIn.instance.initialize();
    Get.offNamed(AppRoutes.googleLogin);
  }

  Future<void> googleLogin() async {
    final user = await signInWithGoogle();
    var data = user.user;
    if (data != null) {
      printMessage("googleLogin displayName ${data.displayName}");
      printMessage("googleLogin photoURL ${data.photoURL}");
      printMessage("googleLogin phoneNumber ${data.phoneNumber}");
      printMessage("googleLogin email ${data.email}");
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    // Trigger the authentication flow
    final googleUser = await GoogleSignIn.instance.authenticate(
      scopeHint: ['email'],
    );

    // Obtain the auth details from the request
    final googleAuth = googleUser.authentication;

    printMessage("signInWithGoogle ID TOKEN :: ${googleAuth.idToken}");
    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // Once signed in, return the UserCredential
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  GoogleSignInAuthentication getAuthTokens(GoogleSignInAccount account) {
    return account.authentication;
  }
}
