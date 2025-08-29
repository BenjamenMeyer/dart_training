import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finstagram/firebase_options.dart';
import 'package:finstagram/pages/home_page.dart';
import 'package:finstagram/pages/login_page.dart';
import 'package:finstagram/pages/register_page.dart';
import 'package:finstagram/services/firebase_service.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:recaptcha_enterprise_flutter/recaptcha.dart';
import 'package:recaptcha_enterprise_flutter/recaptcha_client.dart';

import 'models/config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
    appleProvider: AppleProvider.debug,
    // webProvider: ReCaptchaV3Provider("recaptcha-v3-site-key");
  );
  await loadConfig();
    FirebaseAuth.instance.setSettings(
      appVerificationDisabledForTesting: true,
      forceRecaptchaFlow: false,
    );
  final siteKey = Platform.isAndroid ? "" : "iOS key goes here";
  AppConfig cfg = GetIt.instance.get<AppConfig>();

  RecaptchaClient client = await Recaptcha.fetchClient(
    cfg.Firebase.AuthRecaptchaKey,
  );

  GetIt.instance.registerSingleton<FirebaseService>(FirebaseService());
  runApp(const MyApp());
}

Future<void> loadConfig() async {
  String configContent = await rootBundle.loadString(
    "assets/config/config.json",
  );
  Map configData = jsonDecode(
    configContent,
  );
  Map firebaseConfigData = configData["firebase"];
  String recaptchaAndroid = firebaseConfigData["auth"]["recaptcha"]["android"];
  String recaptchaIOS = firebaseConfigData["auth"]["recaptcha"]["ios"];
  GetIt.instance.registerSingleton<AppConfig>(
    AppConfig(
      Firebase: FirebaseConfig(
        AuthService: HostPortConfig(
          Host: firebaseConfigData["auth"]["host"],
          Port: firebaseConfigData["auth"]["port"],
        ),
        AuthRecaptchaKey: Platform.isAndroid ? recaptchaAndroid : recaptchaIOS,
        DatabaseService: HostPortConfig(
          Host: firebaseConfigData["database"]["host"],
          Port: firebaseConfigData["database"]["port"]
        ),
        FirestoreURL: firebaseConfigData["firestore"],
        StorageService: HostPortConfig(
          Host: firebaseConfigData["storage"]["host"],
          Port: firebaseConfigData["storage"]["port"]
        ),
      ),
    )
  );

  FirebaseFirestore.instance.settings = Settings(
    host: firebaseConfigData["firestore"],
    sslEnabled: false,
    persistenceEnabled: false,
  );

  FirebaseAuth.instance.useAuthEmulator(
    firebaseConfigData["auth"]["host"],
      firebaseConfigData["auth"]["port"],
  );

  FirebaseStorage.instance.useStorageEmulator(
    firebaseConfigData["storage"]["host"],
    firebaseConfigData["storage"]["port"],
  );

  FirebaseDatabase.instance.useDatabaseEmulator(
    firebaseConfigData["database"]["host"],
    firebaseConfigData["database"]["port"],
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finstagram',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      initialRoute: 'login',
      routes: {
        'register': (context) => RegisterPage(),
        'login': (context) => LoginPage(),
        'home': (context) => HomePage(),
      },
    );
  }
}