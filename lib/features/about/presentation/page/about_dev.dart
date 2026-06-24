import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutDev extends StatelessWidget {
  const AboutDev({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryDarkGreen = Color(0xFF0F5132);
    const accentGreen = Color(0xFF81C784);
    const matteDark = Color(0xFF111A12);
    const scaffoldBg = Color(0xFFF5F8F6);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: primaryDarkGreen,
        automaticallyImplyLeading: false,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0x33FFFFFF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
        title: const Text(
          "About UdhariPlus",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            /// App Logo
            CircleAvatar(
              radius: 75,
              backgroundColor: Colors.white,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/images/logo.jpg',
                  width: Get.size.width * .3,
                  height: Get.size.height * .15,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "UdhariPlus",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: matteDark,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Smart Credit Management App",
              style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
            ),

            const SizedBox(height: 24),

            /// About App Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 45,
                    color: primaryDarkGreen,
                  ),
                  SizedBox(height: 12),
                  Text(
                    "About UdhariPlus",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "UdhariPlus helps shopkeepers, business owners, and individuals manage customer credit records efficiently. Track udhari transactions, monitor dues, and maintain accurate records with a simple and user-friendly interface.",
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.6, fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// Features
            _infoTile(
              Icons.storage_outlined,
              "Database",
              "SQLite Local Database",
            ),

            _infoTile(
              Icons.offline_bolt_outlined,
              "Mode",
              "100% Offline Working",
            ),

            _infoTile(
              Icons.security_outlined,
              "Privacy",
              "Data Stored Only On Device",
            ),

            _infoTile(
              Icons.people_alt_outlined,
              "Target Users",
              "Shopkeepers & Small Businesses",
            ),

            _infoTile(
              Icons.receipt_long_outlined,
              "Purpose",
              "Track Customer Credit Records",
            ),

            _infoTile(Icons.code, "Built With", "Flutter, Dart, GetX & SQLite"),

            const SizedBox(height: 24),

            /// Developer Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: primaryDarkGreen,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.network(
                        "https://media.licdn.com/dms/image/v2/D5603AQGy1eua2BTp-w/profile-displayphoto-crop_800_800/B56ZxbeeHEKgAI-/0/1771061242925?e=1783555200&v=beta&t=VBsJqZeo1lUJzqfUkUym0q-7PSiCJAY4o-HJAWsitLY",
                        width: Get.size.width * .3,
                        height: Get.size.height * .15,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Developed By",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "Alok Kumar Mishra",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Flutter Developer",
                    style: TextStyle(color: Colors.grey.shade700),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Launch LinkedIn URL
                          },
                          icon: const Icon(Icons.business),
                          label: const Text("LinkedIn"),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Launch GitHub URL
                          },
                          icon: const Icon(Icons.code),
                          label: const Text("GitHub"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// Footer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primaryDarkGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.favorite, color: Colors.white, size: 30),

                  SizedBox(height: 10),

                  Text(
                    "Thank You For Using UdhariPlus",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Your customer records remain private and secure on your device. UdhariPlus does not collect, upload, or share your personal business data.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, height: 1.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Version 1.0.0",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoTile(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF0F5132)),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
