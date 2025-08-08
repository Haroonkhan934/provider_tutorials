import 'package:flutter/material.dart';
import 'package:provider_tutorials/home_screen.dart';
import 'package:provider_tutorials/provider/count_provider.dart';
import 'package:provider_tutorials/provider/example_one_provider.dart';
import 'package:provider_tutorials/screen/count_example.dart';
import 'package:provider_tutorials/screen/example_one.dart';
import 'package:provider_tutorials/screen/favourite/favourite_provider.dart';
import 'package:provider_tutorials/screen/favourite/favourite_screen.dart';
import 'package:provider_tutorials/statefull_widget_screen.dart';
import 'package:provider_tutorials/why_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CountProvider()),
          ChangeNotifierProvider(create: (_) => ExampleOneProvider()),
          ChangeNotifierProvider(create: (_) => FavouriteItemProvider()),

        ],
      child:MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(primarySwatch: Colors.blue), // ThemeData
        home: const FavouriteScreen(),
      ) ,
    );

  }
}
