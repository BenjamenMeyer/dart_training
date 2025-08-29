import 'dart:convert';

import 'package:coincap/services/http_service.dart';
import 'package:flutter/material.dart';

import 'package:coincap/pages/home_page.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

import 'models/config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadConfig();
  registerHTTPService();
  // var r = await GetIt.instance.get<HTTPService>().get(
  //   path: "/ping",
  // );
  // print(r);
  runApp(const MyApp());
}

Future<void> loadConfig() async {
  String configContent = await rootBundle.loadString(
    "assets/config/main.json",
  );
  Map configData = jsonDecode(
      configContent,
  );
  GetIt.instance.registerSingleton<AppConfig>(
    AppConfig(
      COIN_API_API_KEY: configData["API_KEY"],
      COIN_API_BASE_URL: configData["COIN_API_BASE_URL"],
    ),
  );
}

void registerHTTPService() {
  GetIt.instance.registerSingleton<HTTPService>(
    HTTPService(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coincap',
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
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Color.fromRGBO(88, 60, 197, 1.0),
      ),
      home: SafeArea(
        child: HomePage()
      ),
    );
  }
}