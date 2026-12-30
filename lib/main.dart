import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pseb_app/alligment,spacing_screen.dart';
import 'package:pseb_app/counter.dart';
import 'package:pseb_app/counter_provider.dart';
import 'package:pseb_app/firebase_options.dart';
import 'package:pseb_app/gridviewpraxtice.dart';
import 'package:pseb_app/homescreen.dart';
import 'package:pseb_app/image,textfeild,icon,button_practice.dart';
import 'package:pseb_app/listpractice.dart';
import 'package:pseb_app/login_screen.dart';
import 'package:pseb_app/loginscreen.dart';
import 'package:pseb_app/readAllbook.dart';
import 'package:pseb_app/row_column_screen.dart';
import 'package:pseb_app/selective_widget.dart';
import 'package:pseb_app/sign_up_screen.dart';
import 'package:pseb_app/stackpractice.dart';
import 'package:pseb_app/watsap.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CounterProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.purple),
      ),

      //I have changed the home screen from MyHomePage to Homescreen
      home: Homescreen(),
    );
  }
}

//havschvqwhvchvih'qvwchivic'hvci'
//JdcbwcbkBSCKKC