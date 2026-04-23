import 'package:flutter/material.dart';
import 'package:food_delivery/pages/bottom_navbar.dart';
import 'package:food_delivery/pages/food_details.dart';

void main() {
  // *****************************************
  // This piece of code is used to define what
  // device orientation are allowed in this app
  // ******************************************
  // WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitDown,
  //   DeviceOrientation.portraitUp,
  // ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodak',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          onPrimary: Colors.deepOrange,
        ),
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: AppBarTheme(
            backgroundColor: Colors.grey[200],
            centerTitle: true,
            iconTheme: const IconThemeData(
              size: 30,
              color: Colors.black,
            )),
        dividerTheme: const DividerThemeData(
          thickness: 2.0,
          indent: 20,
          endIndent: 20,
        ),
      ),
      routes: {
        '/': (context) => const CustomBottomNavBar(),
        FoodDetails.routeName: (contex) => const FoodDetails()
      },
    );
  }
}
