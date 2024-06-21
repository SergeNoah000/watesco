import 'package:application/auth/controller/collecte_controller.dart';
import 'package:application/auth/controller/recycle_controller.dart';
import 'package:application/pages/admin/collect_statistique.dart';
import 'package:application/pages/admin/recycle_statistique.dart';
import 'package:application/pages/bonus_page.dart';
import 'package:application/pages/categories/glass.dart';
import 'package:application/pages/categories/metal.dart';
import 'package:application/pages/categories/organic.dart';
import 'package:application/pages/categories/paper.dart';
import 'package:application/pages/categories/plastic.dart';
import 'package:application/pages/category_page.dart';
import 'package:application/pages/collecte_page.dart';
import 'package:application/pages/collector_interfaces/notification_collector.dart';
import 'package:application/pages/map_page.dart';
import 'package:application/pages/profile.dart';
import 'package:application/pages/recycle_page.dart';
import 'package:application/pages/splash_screen.dart';
import 'package:application/pages/tranformer_interface/contact_page.dart';
import 'package:application/pages/tranformer_interface/notification_transformer.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  )
      .then((value) {
        Get.put(AuthentificationRepository());
        Get.put(CollectController());
        Get.put(RecycleController());
  });


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      //theme:
      defaultTransition: Transition.leftToRightWithFade,
      transitionDuration: const Duration(milliseconds: 500),
      home: const SplashScreen(),
      //home: const PaymentFormPage(),
      //home: const MapPage(),
      routes: {
        '/collecte': (context) => const CollectePage(),
        '/recyclage': (context) => const RecyclagePage(),
        '/categorie': (context) => const CategoriePage(),
        '/bonus': (context) => BonusPage(),
        '/plastic': (context) => const Plastic(),
        '/glass': (context) => const Glass(),
        '/metal': (context) => const Metal(),
        '/organic': (context) => const Organic(),
        '/paper' : (context) => const Paper(),
        //transformer
         '/contact' : (context) => const ContactPage(),
        '/notify' : (context) => const NotificationTransformer(),
        //collecteur
        '/notification' : (context) => const NotificationCollector(),
        '/map' : (context) => const MapPage(),
        '/profile' : (context) => const Profile(),
        //admin
        '/collectGraph' : (context) => const WasteStatsPage(),
        '/recycleGraph' : (context) => const RecycleWasteStatsPage(),
      },
    );
  }
}



