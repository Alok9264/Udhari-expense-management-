import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:udhari/features/splash/presentation/controller/splash_controller.dart';

class SplashPage extends GetWidget<SplashController> {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F5132), Color(0xFF111A12)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Container(
              //   width: Get.size.width * .4,
              //   height: Get.size.height*.2,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(32),
              //     boxShadow: [
              //       BoxShadow(
              //         color: Colors.black54,
              //         blurRadius: 20,
              //         offset: Offset(0, 10),
              //       ),
              //     ],
              //   ),
              // child: ClipRRect(
              //   borderRadius: BorderRadius.circular(32),
              //   child: Image.asset(
              //     'asset/images/logo.png',
              //     fit: BoxFit.cover,
              //   ),
              // ),
              // ),
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image(
                  image: AssetImage('assets/images/logo.jpg'),
                  width: Get.size.width * .4,
                  height: Get.size.height * .2,
                ),
              ),

              SizedBox(height: 20,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Udhari",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Plus",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: Color(0xFF81C784),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),

              Text(
                "Track • Manage • Stay Ahead",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 48),

              // SizedBox(
              //   width: Get.size.width * .6,
              //   child: LinearProgressIndicator(
              //     minHeight: 3,
              //       color: Color(0xFF81C784)),
              // ),
              SizedBox(
                width: 200,
                child: LinearProgressIndicator(
                  minHeight: 3,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
