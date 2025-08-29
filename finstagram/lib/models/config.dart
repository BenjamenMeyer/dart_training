class HostPortConfig {
  String Host;
  int Port;

  HostPortConfig(
    {
      required this.Host,
      required this.Port,
    }
  );
}

class FirebaseConfig {
  HostPortConfig AuthService;
  String AuthRecaptchaKey;
  HostPortConfig DatabaseService;
  String FirestoreURL;
  HostPortConfig StorageService;

  FirebaseConfig(
    {
      required this.AuthService,
      required this.AuthRecaptchaKey,
      required this.DatabaseService,
      required this.FirestoreURL,
      required this.StorageService,
    }
  );
}

class AppConfig {
  FirebaseConfig Firebase;

  AppConfig(
    {
      required this.Firebase
    }
  );
}