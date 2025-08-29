class AppConfig {
  String COIN_API_BASE_URL;
  String COIN_API_API_KEY;

  AppConfig(
    {
      required this.COIN_API_API_KEY,
      required this.COIN_API_BASE_URL
    }
  );
}