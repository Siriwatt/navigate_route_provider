import 'package:flutter/material.dart';
import 'package:navigate_route_provider/providers/counter_provider.dart';
import 'package:navigate_route_provider/screens/detail_screen.dart';
import 'package:navigate_route_provider/screens/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: const MyApp(),
    ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: HomeScreen.routeName,
      routes:{
        HomeScreen.routeName : (context)=> const HomeScreen(),
        DetailScreen.routeName : (context)=> const DetailScreen() 
      },
    );
  }
}