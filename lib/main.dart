import 'package:flutter/material.dart';
import 'package:product_listing/core/constant/appcolors.dart';
import 'package:product_listing/home_screen/provider/home_provider.dart';
import 'package:product_listing/home_screen/view/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
 runApp(
  MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => HomeProvider()),
    ],
    child:  MyApp(),
  ),
);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deshizon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Appcolors.secondryclr,
          primary: Appcolors.primaryclr,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: HomeScreen(),
    );
  }
}
