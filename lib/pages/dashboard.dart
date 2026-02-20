import 'package:application/auth/controller/collecte_controller.dart';
import 'package:application/pages/login_page.dart';
import 'package:application/pages/notification_recyclable.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List imgData = [
    "lib/assets/poubelle.png",
    "lib/assets/recyclage.png",
    "lib/assets/categorie.jpeg",
    "lib/assets/mini.jpeg"
  ];

  List titles = ["Collecte", "Recyclage", "Categorie", "Bonus"];

  @override
  Widget build(BuildContext context) {
    final authRepo = Get.put(AuthentificationRepository());
    double height, width;
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: width,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF81C784), Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            // borderRadius: BorderRadius.only(
            //   bottomLeft: Radius.circular(30),
            //   bottomRight: Radius.circular(30),
            // ),
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.black26,
            //     blurRadius: 10,
            //     offset: Offset(0, 5),
            //   ),
            // ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: height * 0.23,
                width: width,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 35,
                        left: 20,
                        right: 15,
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () async {
                              // Clear user data
                              Get.find<CollectController>().clearUserData();

                              await authRepo.logout();

                              // Navigate to login screen
                              Get.offAll(() => const LoginPage());
                            },
                            child: const Icon(
                              Icons.door_back_door_outlined,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () async {
                              // Clear user data

                              // Navigate to login screen
                              Get.offAll(() => const PaymentPage());
                            },
                            child: const Icon(
                              Icons.shopping_basket_outlined,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(
                        top: 15,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Accueil",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Bienvenue sur Watesco",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white54,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  //height: height,
                  width: width,
                  padding: const EdgeInsets.only(bottom: 210),
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.1,
                      mainAxisSpacing: 25,
                    ),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: imgData.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          String route;
                          switch (index) {
                            case 0:
                              route = '/collecte';
                              break;
                            case 1:
                              route = '/recyclage';
                              break;
                            case 2:
                              route = '/categorie';
                              break;
                            case 3:
                              route = '/bonus';
                              break;
                            default:
                              route = '/';
                          }
                          Navigator.pushNamed(context, route);
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                spreadRadius: 1,
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Image.asset(
                                imgData[index],
                                width: 100,
                              ),
                              Text(
                                titles[index],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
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
